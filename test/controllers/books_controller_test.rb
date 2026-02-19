require "test_helper"

class BooksControllerTest < ActionDispatch::IntegrationTest
  setup do
    @user = User.create(email: 'test@test.com', password: 'somehardpassword')
    @book = Book.create(user: user)
  end

  test "should reserve book" do
    assert_difference("Book.count") do
      post books_url, params: { book: { status: @book.status, user_email: @book.user_email } }
    end

    assert_redirected_to book_url(Book.last)
  end
end
