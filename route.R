#* Generate a friendly error
#* @get /friendly
function() {
  plumber2::abort_bad_request(
    "Your request could not be parsed"
  )
}
