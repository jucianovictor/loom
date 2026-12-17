using Godot;

namespace Loom;

public partial class AudioController : Node
{
	private const int MixRate = 32000;
	private const float NoteFrequency = 261.63f;
	private static readonly int[] Pentatonic = { 0, 2, 4, 7, 9 };
	private const int MaxScaleStep = 10;
	private static readonly int[] CompleteArpeggio = { 0, 2, 3, 5 };
	private static readonly int[] VictoryArpeggio = { 0, 2, 3, 5, 7, 8, 10 };

	[Export] public AudioStream? NoteStream { get; set; }
	[Export] public AudioStream? TapStream { get; set; }
	[Export] public AudioStream? SlideStream { get; set; }
	[Export] public AudioStream? ErrorStream { get; set; }
	[Export(PropertyHint.Range, "-40,6")] public float SfxVolumeDb { get; set; } = -8f;
	[Export(PropertyHint.Range, "1,16")] public int Polyphony { get; set; } = 8;

	private readonly List<AudioStreamPlayer> _players = new();
	private int _nextPlayer;
	private Tween? _arpeggioTween;

	public override void _Ready()
	{
		for (var i = 0; i < Polyphony; i++)
		{
			var player = new AudioStreamPlayer();
			AddChild(player);
			_players.Add(player);
		}
		NoteStream ??= SynthNote();
		TapStream ??= SynthTap();
		SlideStream ??= SynthSlide();
		ErrorStream ??= SynthError();
	}

	public void PlayTap() => Play(TapStream, (float)GD.RandRange(0.94, 1.06), -4f);
	public void PlaySlide() => Play(SlideStream, (float)GD.RandRange(0.9, 1.1), -6f);
	public void PlayError() => Play(ErrorStream, (float)GD.RandRange(0.97, 1.03), -2f);
	public void PlayComboNote(int combo) => PlayScaleStep(Math.Clamp(combo - 1, 0, MaxScaleStep));
	public void PlayCategoryComplete() => PlayArpeggio(CompleteArpeggio, 0.09f);
	public void PlayVictory() => PlayArpeggio(VictoryArpeggio, 0.12f);

	private void Play(AudioStream? stream, float pitch, float gainDb = 0f)
	{
		if (stream == null)
			return;
		var player = _players[_nextPlayer];
		_nextPlayer = (_nextPlayer + 1) % _players.Count;
		player.Stream = stream;
		player.PitchScale = pitch;
		player.VolumeDb = SfxVolumeDb + gainDb;
		player.Play();
	}

	private void PlayScaleStep(int step)
	{
		var semitones = Pentatonic[step % Pentatonic.Length] + 12 * (step / Pentatonic.Length);
		Play(NoteStream, Mathf.Pow(2f, semitones / 12f));
	}

	private void PlayArpeggio(int[] steps, float interval)
	{
		if (_arpeggioTween != null && _arpeggioTween.IsValid())
			_arpeggioTween.Kill();
		_arpeggioTween = CreateTween();
		foreach (var step in steps)
		{
			var captured = step;
			_arpeggioTween.TweenCallback(Callable.From(() => PlayScaleStep(captured)));
			_arpeggioTween.TweenInterval(interval);
		}
	}

	private AudioStreamWav SynthNote()
	{
		var frames = (int)(MixRate * 1.1f);
		var samples = new float[frames];
		for (var i = 0; i < frames; i++)
		{
			var t = (float)i / MixRate;
			var phase = Mathf.Tau * NoteFrequency * t + 0.25f * Mathf.Sin(Mathf.Tau * 4.5f * t);
			var tone = Mathf.Sin(phase)
				+ 0.32f * Mathf.Sin(2f * phase) * Mathf.Exp(-t * 6f)
				+ 0.1f * Mathf.Sin(3f * phase) * Mathf.Exp(-t * 9f);
			samples[i] = tone * Mathf.Min(t / 0.008f, 1f) * Mathf.Exp(-t * 4.2f) * 0.5f;
		}
		return ToStream(samples);
	}

	private AudioStreamWav SynthTap()
	{
		var frames = (int)(MixRate * 0.09f);
		var samples = new float[frames];
		var phase = 0f;
		for (var i = 0; i < frames; i++)
		{
			var t = (float)i / MixRate;
			phase += Mathf.Tau * Mathf.Lerp(190f, 110f, (float)i / frames) / MixRate;
			samples[i] = Mathf.Sin(phase) * Mathf.Min(t / 0.002f, 1f) * Mathf.Exp(-t * 45f) * 0.8f;
		}
		return ToStream(samples);
	}

	private AudioStreamWav SynthSlide()
	{
		var frames = (int)(MixRate * 0.13f);
		var samples = new float[frames];
		var filtered = 0f;
		for (var i = 0; i < frames; i++)
		{
			filtered = Mathf.Lerp(filtered, (float)GD.RandRange(-1.0, 1.0), 0.22f);
			var envelope = Mathf.Sin(Mathf.Pi * i / frames);
			samples[i] = filtered * envelope * envelope * 0.55f;
		}
		return ToStream(samples);
	}

	private AudioStreamWav SynthError()
	{
		var frames = (int)(MixRate * 0.34f);
		var samples = new float[frames];
		for (var i = 0; i < frames; i++)
		{
			var t = (float)i / MixRate;
			var tone = Mathf.Sin(Mathf.Tau * 146.83f * t) + Mathf.Sin(Mathf.Tau * 155.56f * t);
			samples[i] = tone * Mathf.Min(t / 0.006f, 1f) * Mathf.Exp(-t * 11f) * 0.32f;
		}
		return ToStream(samples);
	}

	private static AudioStreamWav ToStream(float[] samples)
	{
		var frames = samples.Length;
		var fade = Math.Min((int)(MixRate * 0.01f), frames);
		var bytes = new byte[frames * 2];
		for (var i = 0; i < frames; i++)
		{
			var gain = Mathf.Min((float)(frames - i) / fade, 1f);
			var sample = (short)(Mathf.Clamp(samples[i] * gain, -1f, 1f) * 32767f);
			bytes[i * 2] = (byte)(sample & 0xff);
			bytes[i * 2 + 1] = (byte)((sample >> 8) & 0xff);
		}
		return new AudioStreamWav
		{
			Format = AudioStreamWav.FormatEnum.Format16Bits,
			MixRate = MixRate,
			Stereo = false,
			Data = bytes,
		};
	}
}
