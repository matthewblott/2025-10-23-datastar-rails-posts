class PostsController < ApplicationController
  before_action :set_datastar
  before_action :set_post, only: %i[ show edit update destroy ]

  PAGE_SIZE = 5

  def index
    @pagy, @posts = pagy(:countless, Post.recent_first, page: 1, headless: true, limit: PAGE_SIZE)
    # debugger 
  end

  def next_page
    page_number = @datastar.signals['page']
    pagy, posts = pagy(Post.recent_first, page: page_number, headless: true, limit: PAGE_SIZE)

    @datastar.patch_elements(
      render_to_string(
        partial: "posts/index", locals: { posts: posts, pagy: pagy },
        selector: '#posts',
        mode: 'append'
      ),
    )

  end

  def search
    @posts = Post.where("title LIKE ?", "%#{params[:search]}%")
  end

  def show
  end

  def new
    @post = Post.new
  end

  def edit
  end

  def create
    @post = Post.new(post_params)

    if @post.save
      redirect_to @post, notice: "Post was successfully created."
    else
      render :new, status: :unprocessable_content
    end
  end

  def update
    if @post.update(post_params)
      redirect_to @post, notice: "Post was successfully updated.", status: :see_other
    else
      render :edit, status: :unprocessable_content
    end
  end

  def destroy
    @post.destroy!
    redirect_to posts_path, notice: "Post was successfully destroyed.", status: :see_other
  end

  private

  def set_post
    @post = Post.find(params.expect(:id))
  end

  def post_params
    params.expect(post: [ :title, :body ])
  end

  def set_datastar
    @datastar = Datastar.new(
      request: request,
      response: response,
      view_context: view_context)
  end

end
