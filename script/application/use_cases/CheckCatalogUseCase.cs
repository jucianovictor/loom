using Loom.Domain;

namespace Loom.Application;

/// <summary>Só 20–30% dos baralhos podem ter categorias de ícone.</summary>
public sealed class CheckCatalogUseCase
{
	public const float MinImageDeckShare = 0.20f;
	public const float MaxImageDeckShare = 0.30f;

	private readonly DeckRepository _decks;

	public CheckCatalogUseCase(DeckRepository decks) => _decks = decks;

	public IReadOnlyList<string> Execute()
	{
		var problems = new List<string>();
		var (total, illustrated) = _decks.CountCatalog();
		if (total < 0)
		{
			problems.Add("não foi possível contar os baralhos.");
			return problems;
		}
		if (total == 0)
		{
			problems.Add("não há baralhos.");
			return problems;
		}
		var share = (float)illustrated / total;
		if (share < MinImageDeckShare || share > MaxImageDeckShare)
		{
			problems.Add(
				$"baralhos com categorias de ícone: {illustrated} de {total} ({share * 100f:0}%). A faixa permitida é 20–30%."
			);
		}
		return problems;
	}
}
