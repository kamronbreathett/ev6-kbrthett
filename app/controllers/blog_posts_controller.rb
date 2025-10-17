# frozen_string_literal: true

class BlogPostsController < ApplicationController
  before_action :authenticate_user!, except: %i[index show]
  # index didn't allow it to work in the require_permission
  before_action :require_permission, except: %i[index show new create edit update]

  def require_permission
    return unless BlogPost.find(params[:id]).author != current_user

    flash[:error] = 'You do not have permission to do that.'
    redirect_to blog_posts_path
  end

  def index
    @blog_posts = BlogPost.order(created_at: :desc)
    render :index
  end

  def show
    @blog_post = BlogPost.find(params[:id])
    render :show
  end

  def new
    @blog_post = BlogPost.new
    render :new
  end

  def edit
    @blog_post = BlogPost.find(params[:id])
    render :edit
  end

  def create
    @blog_post = current_user.posts.build(params.require(:blog_post).permit(:title, :description))
    if @blog_post.save
      flash[:success] = 'Blog post was successfully created.'
      redirect_to blog_post_path(@blog_post)
    else
      flash.now[:error] = 'Unable to create blog post.'
      render :new, status: :unprocessable_entity
    end
  end

  def update
    @blog_post = BlogPost.find(params[:id])
    if @blog_post.update(params.require(:blog_post).permit(:title, :body))
      flash[:success] = 'Blog post was successfully updated.'
      redirect_to blog_post_path(@blog_post)
    else
      flash.now[:error] = 'Unable to update blog post.'
      render :edit, status: :unprocessable_entity
    end
  end

  def destroy
    @blog_post = BlogPost.find(params[:id])
    @blog_post.destroy
    flash[:success] = 'Blog post was successfully destroyed.'
    redirect_to blog_posts_url
  end
end
