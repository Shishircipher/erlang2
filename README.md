1. Explain the difference between spawn and spawn_link in Erlang

spawn is used to create a new process and return the pid of the new process while spawn_link is used to create a new process and link it to the current process if the linked process dies, the current process will also die. A link is created between the calling process and the new process, atomically.

example by code - [./ex1/spawn_ex1.erl](./ex1/spawn_ex1.erl)

2. What is OTP in Erlang.

OTP is a set of libraries and design principles that help developers build fault-tolerant, distributed, and concurrent applications in Erlang. It provides a framework for building robust and scalable systems by offering a collection of reusable components and best practices for software development. e.g. - gen_server, gen_statem, gen_event, supervisor, application, etc.

3. What is a gen_server, and what are some common use cases for it in an Erlang application?

gen_server is a generic server behavior that provides a standard way to implement server processes in Erlang. It is a state machine that can be used to implement a wide range of server processes. Common use cases include implementing caches, session stores, message queues, and other server processes that need to maintain state and handle concurrent requests.

4. What is tail recursion and give one example.

A function is tail recursive if it calls itself recursively but does not perform any computation after the recursive call returns, and immediately returns to its caller the value of its recursive call. Tail-recursive function is that it can be converted into an iterative form and thus reliving the algorithm from method-stack-overhead.

example by code - [./ex4/tail1.erl](./ex4/tail1.erl)

5. What is difference between handle_call and handle_cast in gen_server?

handle_call is used to send a message to the server and wait for a response (synchronous) while handle_cast is used to send a message to the server and not wait for a response (asynchronous).

example by code - [./ex5/ex5.erl](./ex5/ex5.erl)

6. What is the inbuilt database in erlang?

mnesia is the inbuilt database in erlang. It is a distributed database that can be used to store and retrieve data in an Erlang application. Mnesia is also built on ETS/DETS under the hood.

7. What is try/catch and its importance and give one example?

`try...catch` evaluates an expression and lets you gracefully handle exceptions, errors, or exits instead of letting the process crash. It is important for defending against predictable failures (like division by zero) and ensuring stability.

Example:
```erlang
safe_divide(A, B) ->
    try A / B of
        Result -> Result
    catch
        error:badarith -> {error, division_by_zero}
    end.
```

8. Which is build tools used in erlang and give its commands?

rebar3 is the build tool used in erlang.

| Command | Purpose |
|---|---|
| `rebar3 compile` | Compile the project |
| `rebar3 clean` | Clean the project |
| `rebar3 shell` | Start the Erlang shell |
| `rebar3 eunit` | Run the EUnit tests |
| `rebar3 ct` | Run the Common Test tests |
| `rebar3 release` | Create a release |
| `rebar3 xref` | Check for cross references |
| `rebar3 edoc` | Generate documentation |
| `rebar3 dialyzer` | Check for type errors |
| `rebar3 cover` | Generate coverage report |

9. Write a simple Erlang program where two processes send and receive messages from each other. The first process sends a message to the second process, and the second process replies back with an acknowledgment.

example by code - [./ex9/ex9.erl](./ex9/ex9.erl)

10. Write an Erlang function to reverse a list using recursion/tail recursion. You are not allowed to use the built-in lists:reverse/1 function.

example by code - [./ex10/rev_ll.erl](./ex10/rev_ll.erl)
