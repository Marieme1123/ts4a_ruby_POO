require_relative 'gossip'
require_relative 'view'

class Controller
  def initialize
    # Instance de la view
    @view = View.new
  end

  # ➕ Créer un gossip
  def create_gossip
    # 1. demander infos à la view
    params = @view.create_gossip

    # 2. créer objet Gossip
    gossip = Gossip.new(params[:author], params[:content])

    # 3. sauvegarder
    gossip.save
  end

  # 📄 Afficher les gossips
  def index_gossips
    # 1. récupérer les données
    gossips = Gossip.all

    # 2. envoyer à la view
    @view.index_gossips(gossips)
  end

  # ❌ Supprimer un gossip
  def destroy_gossip
    # 1. récupérer tous les gossips
    gossips = Gossip.all

    # 2. afficher
    @view.index_gossips(gossips)

    # 3. demander index
    index = @view.ask_index

    # 4. supprimer
    Gossip.destroy(index)
  end
end