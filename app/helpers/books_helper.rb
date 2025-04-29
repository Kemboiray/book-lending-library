module BooksHelper
  # Formats an ISBN string with standard hyphens for display.
  # Handles both ISBN-10 and ISBN-13.
  # Returns the original string if it doesn't look like a valid ISBN
  # or is already formatted in an unexpected way.
  def format_isbn(isbn_string)
    return isbn_string if isbn_string.blank? # Handle nil, empty strings gracefully

    # Remove existing hyphens and whitespace, uppercase 'x' if present
    cleaned_isbn = isbn_string.to_s.gsub(/[-\s]/, "").upcase

    case cleaned_isbn.length
    when 13
        # Basic check for 13 digits (standard for ISBN-13)
        if cleaned_isbn.match?(/^\d{13}$/)
          # Apply common ISBN-13 formatting: 97X-G-PPP-SSSSS-C (3-1-3-5-1)
          # Note: Exact hyphenation can vary, this is a common representation.
          "#{cleaned_isbn[0..2]}-#{cleaned_isbn[3]}-#{cleaned_isbn[4..6]}-#{cleaned_isbn[7..11]}-#{cleaned_isbn[12]}"
        else
          isbn_string # Return original if not 13 digits
        end
    when 10
        # Basic check for 9 digits followed by a digit or 'X' (standard for ISBN-10)
        if cleaned_isbn.match?(/^\d{9}[\dX]$/)
          # Apply common ISBN-10 formatting: G-PPP-SSSSS-C (1-3-5-1)
          # Note: Exact hyphenation can vary, this is a common representation.
          "#{cleaned_isbn[0]}-#{cleaned_isbn[1..3]}-#{cleaned_isbn[4..8]}-#{cleaned_isbn[9]}"
        else
          isbn_string # Return original if not 9 digits + digit/X
        end
    else
        isbn_string # Return original string if length is not 10 or 13
    end
  end
end
