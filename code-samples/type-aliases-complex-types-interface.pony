actor Main
  new create(env: Env) =>
    let duck: FlyingSwimmer = Duck
    env.out.print(duck.fly() + " " + duck.swim())

interface Flyer
  fun fly(): String

interface Swimmer
  fun swim(): String

type FlyingSwimmer is (Flyer & Swimmer)

class Duck
  fun fly(): String => "Flap!"
  fun swim(): String => "Splash!"
