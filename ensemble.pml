# ModMol Postgrad - six conformations from the loaded MD trajectory
# Usage in PyMOL: @ensemble.pml
# Requires a molecular object named MD with a loaded trajectory.

python
from pymol import cmd

if 'MD' not in cmd.get_names('objects') or cmd.count_states('MD') < 2:
    print('Load the MD object and its trajectory first.')
elif cmd.count_atoms('MD and polymer.protein and name CA') == 0:
    print('No protein C-alpha atoms found in MD.')
else:
    cmd.mstop()
    cmd.set('all_states', 0)
    cmd.set('grid_mode', 0)
    cmd.enable('MD')
    cmd.intra_fit('MD and polymer.protein and name CA', 1)
    cmd.delete('conf_*')
    cmd.disable('all')
    cmd.frame(1)

    n = cmd.count_states('MD')
    colors = ['blue', 'cyan', 'green', 'yellow', 'orange', 'red']
    for i, color in enumerate(colors):
        state = 1 + round(i * (n - 1) / 5)
        obj = 'conf_%d' % (i + 1)
        cmd.create(obj, 'MD and polymer.protein', state, 1)
        cmd.hide('everything', obj)
        cmd.show('cartoon', obj)
        cmd.cartoon('tube', obj)
        cmd.color(color, obj)
        cmd.set('cartoon_tube_radius', 0.15, obj)
        cmd.set('cartoon_transparency', 0.1, obj)
        cmd.enable(obj)
        print('%s: frame %d/%d (%s)' % (obj, state, n, color))

    cmd.disable('MD')
    cmd.set('orthoscopic', 1)
    cmd.set('specular', 0.1)
    cmd.set('ambient', 0.5)
    cmd.set('ray_shadows', 0)
    cmd.set('antialias', 2)
    cmd.bg_color('white')
    cmd.orient('conf_*')
    print('Ensemble ready. Blue = first frame; red = last frame.')
python end
