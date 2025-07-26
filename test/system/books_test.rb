require "application_system_test_case"

class BooksTest < ApplicationSystemTestCase
  setup do
    @book = books(:three)
    sign_in_as(users(:admin))
  end

  test "visiting the index" do
    visit books_url
    assert_selector "h1", text: "Books"
  end

  test "should create book" do
    visit books_url
    click_on "New book"

    fill_in "Author", with: @book.author
    fill_in "Description", with: @book.description
    fill_in "Isbn", with: "9781234567897"  # Use a unique valid ISBN-13
    fill_in "Title", with: @book.title
    click_on "Create Book"

    assert_text "Book was successfully created"
    click_on "Back"
  end

  test "should update Book" do
    visit book_url(@book)
    click_on "Edit", match: :first

    fill_in "Author", with: @book.author
    fill_in "Description", with: @book.description
    fill_in "Isbn", with: @book.isbn
    fill_in "Title", with: @book.title
    click_on "Update Book"

    assert_text "Book was successfully updated"
    click_on "Back"
  end

  test "should destroy Book" do
    visit book_url(@book)
    accept_confirm { click_on "Delete", match: :first }

    assert_text "Book record was successfully destroyed"
  end
end
