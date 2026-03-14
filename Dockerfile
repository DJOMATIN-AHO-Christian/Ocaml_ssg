FROM ocaml/opam:debian-12-ocaml-5.1

# Set the working directory
WORKDIR /app

# Install dependencies first (to cache them)
RUN opam update && opam install -y dune omd

# Copy the rest of the application
COPY --chown=opam:opam . .

# Run the generator when the container starts
CMD bash -c "eval $$(opam env) && dune build && dune exec bin/ssg.exe"
