class BooksController < ApplicationController
  before_action :set_book, only: %i[ show edit update destroy borrow ]

  # GET /books or /books.json
  def index
    @books = Book.all
  end

  # GET /books/1 or /books/1.json
  def show
  end

  # GET /books/new
  def new
    @book = authorize Book.new
  end

  # GET /books/1/edit
  def edit
  end

  # POST /books or /books.json
  def create
    @book = authorize Book.new(book_params)

    respond_to do |format|
      if @book.save
        format.html { redirect_to @book, notice: "Book was successfully created." }
        format.json { render :show, status: :created, location: @book }
      else
        format.html { render :new, status: :unprocessable_entity }
        format.json { render json: @book.errors, status: :unprocessable_entity }
      end
    end
  end

  # PATCH/PUT /books/1 or /books/1.json
  def update
    respond_to do |format|
      if @book.update(book_params)
        format.html { redirect_to @book, notice: "Book was successfully updated." }
        format.json { render :show, status: :ok, location: @book }
      else
        format.html { render :edit, status: :unprocessable_entity }
        format.json { render json: @book.errors, status: :unprocessable_entity }
      end
    end
  end

  # DELETE /books/1 or /books/1.json
  def destroy
    respond_to do |format|
      if @book.destroy
        format.html { redirect_to books_path, status: :see_other, notice: "Book record was successfully destroyed." }
        format.json { head :no_content }
      else
        alert_message = @book.errors.full_messages.first || "Book record could not be destroyed."
        format.html { redirect_to @book, alert: alert_message }
        format.json { render json: borrowing.errors, status: :unprocessable_entity }
      end
    end
  end

  def borrow
    borrowing = Borrowing.new user: Current.user, book: @book
    respond_to do |format|
      if borrowing.save
        format.html { redirect_to borrowings_path, notice: "Borrowing record was successfully created." }
      else
        alert_message = borrowing.errors.full_messages.first || "Borrowing record could not be created."
        format.html { redirect_to @book, alert: alert_message }
        format.json { render json: borrowing.errors, status: :unprocessable_entity }
      end
    end
  end

  private
    # Use callbacks to share common setup or constraints between actions.
    def set_book
      @book = authorize Book.find(params.expect(:id))
    end

    # Only allow a list of trusted parameters through.
    def book_params
      params.expect(book: [ :title, :author, :isbn, :description, :inventory_count ])
    end
end
