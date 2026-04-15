require 'csv'

class Gossip
  attr_reader :author, :content

  def initialize(author, content)
    @author = author
    @content = content
  end

  # ➕ Sauvegarder un gossip
  def save
    CSV.open("db/gossip.csv", "ab") do |csv|
      csv << [@author, @content]
    end
  end

  # 📄 Lire tous les gossips
  def self.all
    all_gossips = []

    # Lire chaque ligne du CSV
    CSV.foreach("db/gossip.csv") do |row|
      author = row[0]
      content = row[1]

      gossip = Gossip.new(author, content)
      all_gossips << gossip
    end

    return all_gossips
  end

  # ❌ Supprimer un gossip
  def self.destroy(index)
    gossips = self.all

    # supprimer l'élément
    gossips.delete_at(index)

    # réécrire tout le fichier
    CSV.open("db/gossip.csv", "wb") do |csv|
      gossips.each do |gossip|
        csv << [gossip.author, gossip.content]
      end
    end
  end
end