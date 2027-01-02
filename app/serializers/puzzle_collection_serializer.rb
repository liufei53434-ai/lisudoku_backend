class PuzzleCollectionSerializer < ActiveModel::Serializer
  attributes :id, :name, :url
  has_many :puzzles, serializer: PuzzleSerializer

  def puzzles
    difficulty_order = Puzzle.difficulties.keys.each_with_index.to_h
    object.puzzles.sort_by { |puzzle| [puzzle.variant, difficulty_order[puzzle.difficulty], puzzle.id] }
  end
end
