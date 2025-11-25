### Simple time logger script (your version)

runcondition = TRUE
counter = 0

while (runcondition) {
  print(Sys.time())
  Sys.sleep(5)
  counter = counter + 1

  if (counter > 10) {
    runcondition = FALSE
  }
}
