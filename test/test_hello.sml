structure TestHello =
struct
  structure Assert = SMLUnit.Assert
  structure Test = SMLUnit.Test

  fun test_hello () =
    let val act = hello "bob"
        val exp = "hello, bob!"
    in (Assert.assertEqualString act exp)
    end

  fun suite () =
    Test.labelTests [("test hello 'bob'", test_hello)]

end
