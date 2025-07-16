class ArticlesController < ApplicationController
  def list # The method gives you a printout of all the books in the database
    @articles = Article.all
  end

  def hide
    article= Article.find(params[:id])
    article.update(hidden: true)
    redirect_to admin_path
  end

  def unhide
    article= Article.find(params[:id])
    article.update(hidden: false)
    redirect_to admin_path
  end
  def show # The method displays only further details on a single book.
    @article = Article.find(params[:id])
  end
  def new # The method lets Rails know that you will create a new object
    @article = Article.new
    @categories = Category.all
  end
  def create # The method creates a record into the database
    @article=Article.new(article_params)
    if @article.save
      redirect_to :action => 'list'
    else
      @categories = Category.all
      render :action => 'new'
    end
  end
  def article_params
    params.require(:article).permit(:title, :category_id, :source, :published_at, :content)
  end
  def edit #The method looks nearly identical to the show method but EDITABLE
    @article = Article.find(params[:id])
    @categories = Category.all
  end
  def update #This method will be called after the edit method and update the changes into the database.
    @article = Article.find(params[:id])
    if @article.update(article_params)
      redirect_to :action => 'show', :id => @article
    else
      @categories = Category.all
      render :action => 'edit'
    end
  end
  def destroy #delete a record into the database
    Article.find(params[:id]).destroy
    redirect_to admin_path
  end
  def show_category
    @category=Category.all
  end
  def cat_articles
    @categories=Category.includes(:articles)
  end
  def search
    if params[:query].present?
      # Perform a case-insensitive search for exact keywords in title and content
      @articles = Article.where("LOWER(title) LIKE :query OR LOWER(content) LIKE :query", query: "%#{params[:query].downcase}%")
    else
      @articles = Article.all  # Optional: load all articles if no query is present
    end
  end

  def admin
    @articles = Article.all
  end

end
