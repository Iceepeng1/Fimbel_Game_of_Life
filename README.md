# 3D Game of Life

## Project Overview

An interactive, procedurally generated 3D cellular automaton inspired by Conway's Game of Life, developed in Godot 4 using GDScript.

The simulation allows users to explore emergent behaviour in a three-dimensional environment by adjusting population density, simulation speed, cell geometry and colour.

Play the game: https://iceepeng1.github.io/Fimbel_Game_of_Life/ 

## Features

- Procedurally generated 3D cell population
- Four cell geometries: cube, sphere, pyramid and cylinder
- Custom colour palette based on the traditional RYB colour wheel
- Randomised shape and colour generation
- Adjustable initial population density
- Adjustable simulation speed
- Start, pause, reset and single-generation controls
- Real-time population and generation statistics
- Interactive 3D camera with mouse and touch controls

## Simulation Rules

The simulation uses a three-dimensional Moore neighbourhood, consisting of 26 possible neighbours.

The default rule is B5/S45:

- Birth: A dead cell with exactly five living neighbours becomes alive.
- Survival: A living cell with four or five living neighbours survives.
- Death: All other living cells die.

Birth and survival rules can be modified through the Godot Inspector.

## Controls

- Right-click and drag: Rotate the camera.
- Mouse wheel: Zoom in and out.
- Touch drag: Rotate the camera.
- Pinch: Zoom in and out.
- Start: Run the simulation.
- Pause: Pause the simulation.
- Next Generation: Advance one generation.
- Reset: Generate a new initial population using the selected settings.

## Technical Design

The project separates simulation logic from visual representation. Living cells are stored in a dictionary using three-dimensional integer coordinates.

Cell meshes and materials are generated procedurally and reused across instances. Each generation is calculated independently before replacing the previous generation, ensuring simultaneous updates.

## Future Development

A proposed alternative simulation mode will introduce trait-based inheritance:

- A six-neighbour von Neumann neighbourhood for inheritance.
- Continuous numerical traits representing geometric pointiness.
- Colour inheritance based on red, yellow and blue pigment proportions.
- Majority-based cyclical colour progression through tertiary colours, brown, black and white.
- Player-adjustable inheritance strength.

This mode is currently conceptual and is not implemented in the present release.

## Development Process and AI Disclosure

This project was designed and implemented by me with AI-assisted programming support from ChatGPT. I created the orginal prompt with the aid of GPT and then directed the creative, functional and technical design, constructed the project in Godot, implemented and tested the code, and made decisions regarding functionality and scope.

Throughout development, I actively questioned proposed implementations, suggested structural improvements, explored alternative approaches and contributed to decisions regarding code organisation, reusability, efficiency and extensibility. These discussions frequently led to revisions of the proposed implementation.

ChatGPT served as a programming tutor and technical advisor, generating code snippets, explaining programming concepts, suggesting architectural approaches and assisting with debugging.

Development followed an incremental, collaborative process intended to build my understanding of the underlying programming concepts while maintaining my ownership of the design and technical decision-making. I had typed all the code rather than copy and pasting it to help expand my coding knowlege, and I highly reccomend this method for anyone else who choses to use the tutorial. 

## Development Tools

- Godot 4
- GDScript
- Visual Studio Code
- Git and GitHub
- ChatGPT


## Want to build the game yourself with GPT, you can use my prompt in ChatGPT:
See the AI_Tutor_Prompt file
