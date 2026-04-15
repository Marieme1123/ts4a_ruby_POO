class View

  # ➕ Demander un gossip
  def create_gossip
    puts "Nom de l'auteur ?"
    author = gets.chomp

    puts "Contenu du gossip ?"
    content = gets.chomp

    # Retour sous forme de hash
    return { author: author, content: content }
  end

  # 📄 Afficher les gossips
  def index_gossips(gossips)
    puts "\nListe des gossips :"

    gossips.each_with_index do |gossip, index|
      puts "#{index} - #{gossip.author} : #{gossip.content}"
    end
  end

  # ❌ Demander index
  def ask_index
    puts "Quel gossip veux-tu supprimer ? (index)"
    return gets.chomp.to_i
  end
end