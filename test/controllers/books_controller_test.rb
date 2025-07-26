require "test_helper"

class BooksControllerTest < ActionDispatch::IntegrationTest
  setup do
    @book = books(:one)
    sign_in_as(users(:admin))
  end

  test "should get index" do
    get books_url
    assert_response :success
  end

  test "should get new" do
    get new_book_url
    assert_response :success
  end

  test "should create book" do
    assert_difference("Book.count") do
      post books_url, params: { book: { author: "New Author", description: "New Description", isbn: "9780132350884", title: "New Book", inventory_count: 1 } }
    end

    assert_redirected_to book_url(Book.last)
  end

  test "should show book" do
    get book_url(@book)
    assert_response :success
  end

  test "should get edit" do
    get edit_book_url(@book)
    assert_response :success
  end

  test "should update book" do
    patch book_url(@book), params: { book: { author: @book.author, description: @book.description, isbn: @book.isbn, title: @book.title, inventory_count: 1 } }
    assert_redirected_to book_url(@book)
  end

  test "should destroy book" do
    book_to_delete = books(:three)  # Book without borrowings
    assert_difference("Book.count", -1) do
      delete book_url(book_to_delete)
    end

    assert_redirected_to books_url
  end
end
