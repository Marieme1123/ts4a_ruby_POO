require_relative 'controller'

class Router
  def initialize
    # Création d’une instance du controller
    @controller = Controller.new
  end

  def perform
    puts "Bienvenue dans The Gossip Project !"

    while true
      puts "\nQue veux-tu faire ?"
      puts "1. Créer un gossip"
      puts "2. Voir tous les gossips"
      puts "3. Supprimer un gossip"
      puts "4. Quitter"

      choice = gets.chomp.to_i

      case choice
      when 1
        puts "Création d’un gossip"
        @controller.create_gossip

      when 2
        puts "Liste des gossips"
        @controller.index_gossips

      when 3
        puts "Suppression d’un gossip"
        @controller.destroy_gossip

      when 4
        puts "À bientôt !"
        break

      else
        puts "Choix invalide"
      end
    end
  end
end