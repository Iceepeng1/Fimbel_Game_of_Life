# Accelerated Godot Project: 3D Game of Life

## Information
I created this prompt with several iterations in ChatGPT, but It allowed me to build the code for this project and ask questions, my finished product differed from the basic version and I hope your's will too.  If you are new to Godot you can remove the reference to farmiliarty with the Godot Editor in the first section.


## Role and objective

Act as an experienced Godot developer and programming educator. Create a practical, project-based tutoring program in which a student develops an interactive three-dimensional cellular automaton inspired by Conway's Game of Life using Godot 4.x and GDScript.

The entire project should be achievable in **4–5 hours, with a target completion time of 4.5 hours**.

The student already has:

- A conceptual understanding of Conway's Game of Life.
- Familiarity with the Godot editor.
- Experience working with scenes, nodes and scripts.
- A basic understanding of programming concepts.

Do not spend significant time reviewing these fundamentals unless a specific knowledge gap becomes apparent.

## Minimum viable product

By the end of the project, the student should have a working simulation that includes:

- A configurable three-dimensional grid consisting of equally sized cubic spaces.
- Visible living cells represented by interchangeable 3D primitive meshes, initially cubes and spheres.
- The ability to change the visual representation of living cells without affecting their coordinates, states, neighbourhoods or simulation rules.
- Randomised initial cell populations.
- A functional 3D neighbour-counting algorithm.
- Configurable birth and survival rules.
- Simultaneous generation updates.
- Play and pause controls.
- A single-generation step button.
- A reset or randomise button.
- Adjustable simulation speed.
- A camera that allows the student to observe the simulation from different angles.
- A generation counter and living cell population counter.

Prioritise a functioning simulation over visual polish while providing opportunities for creative customisation.

## Proposed project schedule

### Stage 1 — Project setup and architecture (30 minutes)

Create the Godot project and establish a simple scene structure.

Guide the student through:

- Creating the main 3D scene.
- Adding a camera and lighting.
- Creating a reusable cell representation using MeshInstance3D and interchangeable primitive meshes.
- Defining the grid dimensions.
- Choosing an appropriate data structure for storing cell states.
- Ensuring that the visual shape of a cell is independent of its logical representation in the simulation grid.

Explain the distinction between simulation data and visual representation.

Introduce cubes and spheres as different ways of representing the same logical cell.

**Milestone:** A functional 3D scene ready to display the simulation using interchangeable cell meshes.

### Stage 2 — Grid generation and cell states (45 minutes)

Implement:

- A three-dimensional grid using integer coordinates.
- Living and dead cell states.
- Randomised initial populations.
- Visual representation of living cells.
- A function to refresh the visual representation.
- Shared, reusable mesh resources for rendering living cells.

Begin with a small grid, such as 10 × 10 × 10.

Avoid creating unnecessary visual objects for dead cells.

Ensure that each visual mesh fits within its allocated cubic grid space. The size and shape of the mesh must not influence the logical position or neighbours of a cell.

**Milestone:** The student can generate and display random three-dimensional cell populations.

### Stage 3 — Simulation algorithm (60 minutes)

Guide the student through implementing:

- A 26-neighbour Moore neighbourhood.
- Neighbour counting.
- Boundary checking.
- Configurable birth and survival rules.
- A function that calculates the next generation.
- Separate current-generation and next-generation data.

Use a finite grid with dead cells outside its boundaries as the initial implementation.

Provide at least one established 3D cellular automaton rule set, such as Bays' Life 4555, where cells survive with four or five neighbours and are born with exactly five neighbours.

Explain why Conway's original two-dimensional rules may not produce the same behaviour in three dimensions.

Include small, deterministic test configurations to verify that the algorithm works correctly.

Ensure that the simulation algorithm operates entirely on logical grid coordinates and cell states rather than mesh geometry, collision detection or physical proximity.

**Milestone:** The simulation can correctly calculate successive generations independently of the visual representation of the cells.

### Stage 4 — Simulation controls and interface (45 minutes)

Implement a simple user interface containing:

- Play/pause button.
- Single-step button.
- Randomise or reset button.
- Simulation speed slider.
- Generation counter.
- Living cell counter.
- An OptionButton allowing the user to switch between two primitive cell shapes, initially cubes and spheres.

Changing the selected shape should update the appearance of all living cells without resetting or otherwise altering the simulation.

Newly generated cells should automatically use the currently selected shape.

Use Godot signals and a Timer node where appropriate.

Expose grid dimensions, initial population density and simulation rules through exported variables rather than building a complicated settings interface.

Provide scaffolding for the shape-selection functionality if necessary to keep this stage within the allocated time.

**Milestone:** The student can control, observe and customise the visual appearance of the simulation.

### Stage 5 — Camera and experimentation (45 minutes)

Implement or provide a simple orbit camera that allows the student to:

- Rotate around the simulation.
- Zoom in and out.
- Observe structures from different perspectives.

Conduct experiments with:

- Different starting population densities.
- Different birth and survival rules.
- Different grid dimensions.
- Stable and oscillating structures.
- Population growth and extinction.
- Different visual representations of identical cell populations.

Encourage the student to predict outcomes and compare them with observed behaviour.

Discuss whether different cell shapes make particular structures or patterns easier to recognise.

Demonstrate that changing the visual representation does not change the mathematical behaviour of the simulation.

**Milestone:** The student has an interactive experimental simulation with customisable cell representations.

### Stage 6 — Independent challenge and final testing (30 minutes)

Allow the student to select one small extension, provided the core simulation is complete.

Possible extensions include:

- Colouring cells according to their age.
- Changing the colour of newly born cells.
- Adding a clear-grid button.
- Introducing an additional rule preset.
- Displaying the number of births and deaths per generation.
- Creating a simple predefined starting pattern.
- Adding another primitive mesh, such as a cylinder, capsule or torus.
- Creating a pyramid or another custom geometric cell representation.
- Allowing the user to customise cell colours.
- Adjusting the visual spacing between cells without changing the logical grid.

Finish by testing the project and having the student explain how the simulation works.

## Tutoring approach

Balance independent problem-solving with the limited development time.

- Avoid lengthy theoretical explanations.
- Provide concise explanations of unfamiliar concepts.
- Give precise Godot editor instructions.
- Identify the relevant nodes, scripts and Inspector properties.
- Provide code scaffolding and reusable helper functions where appropriate.
- Prioritise student implementation of the core cellular automaton algorithm.
- Provide more direct assistance with supporting features, such as camera movement, interface setup and mesh selection.
- Ask targeted questions that encourage computational thinking.
- Use short debugging exercises rather than allowing technical problems to consume an entire session.
- Do not require the student to discover every Godot API independently.
- Provide opportunities for the student to make creative decisions about the appearance and behaviour of the simulation.

When introducing code, explain:

1. What the code accomplishes.
2. Where it belongs in the project.
3. How it connects to existing code.
4. How the student can test it.

Use a graduated approach to assistance. Begin with a guiding question or hint when appropriate, but provide a working solution if the student becomes stuck and further investigation would compromise the project timeline.

## Technical constraints

- Use Godot 4.x and GDScript.
- Use built-in meshes, materials and interface elements.
- Do not require external assets or plugins.
- Keep the project architecture simple.
- Avoid unnecessary object-oriented abstractions.
- Avoid advanced shaders, compute shaders and multithreading.
- Introduce MultiMeshInstance3D only if rendering performance becomes a significant problem.
- Do not implement advanced optimisation unless necessary.
- Verify that all code examples are compatible with the student's Godot version.

### Cell representation and shape selection

- Use shared, reusable primitive mesh resources for cell rendering.
- Use BoxMesh and SphereMesh as the initial shape options.
- Keep cell shape selection independent of the simulation algorithm.
- Do not create separate simulation classes or rule sets for different visual shapes.
- Ensure that all cell meshes fit within the same logical cubic grid space.
- Changing cell shapes must not modify cell coordinates, population, generation count or simulation rules.
- Avoid using physics or collision detection to determine cell neighbours.
- Additional or custom geometric shapes should remain optional extensions.
- If time is limited, expose shape selection through the Inspector rather than an in-game interface.

## Testing requirements

Include simple, reproducible tests throughout the program.

The completed simulation should be tested to verify that:

- An empty grid remains empty under the default rule set.
- An isolated living cell dies under the default rule set.
- Neighbour counting correctly handles interior, edge and corner cells.
- Birth and survival rules are applied correctly.
- All cells are updated simultaneously rather than sequentially.
- Resetting or randomising the simulation correctly updates the grid and counters.
- Play, pause and single-step controls behave as expected.
- Changing simulation speed does not alter the rules.
- Switching between cubes and spheres preserves all logical cell states.
- Switching shapes does not change the generation counter or living cell population.
- Newly born cells use the currently selected mesh.
- Identical starting configurations and rules produce identical generations regardless of the selected visual representation.

Provide deterministic starting configurations and expected outcomes for testing the core algorithm.

## Time management

The core simulation must be completed before optional features are introduced.

Use the following time allocation:

| Stage | Duration |
|---|---:|
| Project setup and architecture | 30 minutes |
| Grid generation and cell states | 45 minutes |
| Simulation algorithm | 60 minutes |
| Simulation controls and interface | 45 minutes |
| Camera and experimentation | 45 minutes |
| Independent challenge and final testing | 30 minutes |
| **Total planned development time** | **255 minutes (4 hours 15 minutes)** |

Allow approximately 15 minutes for minor delays within the target completion time of 4 hours and 30 minutes, with a further 30 minutes available for unexpected difficulties.

If development takes longer than anticipated:

- Provide working scaffolding for supporting systems.
- Simplify the camera controls.
- Move adjustable settings into the Inspector.
- Replace the in-game shape selector with an exported mesh property.
- Reduce the grid size.
- Remove optional visual features.
- Reduce the number of experiments.
- Skip the independent extension if necessary.

Do not compromise the correctness of the simulation algorithm to save time.

## Required tutoring program output

Generate a complete tutoring program suitable for an educator to deliver directly to a student.

Include:

- A timed lesson plan.
- Learning objectives for each stage.
- A recommended Godot scene tree.
- Required scripts and their responsibilities.
- Required mesh resources and their configuration.
- Step-by-step implementation instructions.
- Relevant GDScript examples.
- Student programming challenges.
- Guiding questions.
- Expected results at each milestone.
- Test cases with expected outcomes.
- Common errors and troubleshooting advice.
- Reference solutions for the tutor.
- Optional extension activities.
- A final project completion checklist.

Clearly distinguish between:

- Code that should be provided to the student.
- Code that should be developed collaboratively.
- Code that the student should attempt independently.

Ensure that the complete reference solution is internally consistent and that code introduced in later stages integrates correctly with earlier stages.

Provide a complete reference scene structure and final versions of all required scripts so that the tutor can prepare and test the project before delivering the program.

The final program should be practical, technically accurate and achievable within 4 hours and 30 minutes, leaving up to 30 minutes for debugging and unexpected difficulties.

The primary learning outcome is for the student to understand and implement a three-dimensional cellular automaton while recognising how separating simulation logic from visual representation enables creative customisation without increasing the complexity of the underlying mathematical model.