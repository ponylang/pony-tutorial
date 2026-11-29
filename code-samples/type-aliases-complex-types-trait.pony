actor Main
  new create(env: Env) =>
    let duck: FlyingSwimmer = Duck
    env.out.print(duck.fly() + " " + duck.swim())

trait Flyer
  fun fly(): String => "Flap!"

trait Swimmer
  fun swim(): String => "Splash!"

type FlyingSwimmer is (Flyer & Swimmer)

class Duck is FlyingSwimmer
