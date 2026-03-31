/**
 * ACES 3D Scenes Logic
 * Handles Three.js background and micro-animations
 */

class ACES_3D {
    constructor() {
        this.scenes = {};
    }

    /**
     * Initialize the background Code Hexagon
     */
    initBackground(containerId) {
        const container = document.getElementById(containerId);
        if (!container) return;

        const scene = new THREE.Scene();
        const camera = new THREE.PerspectiveCamera(75, window.innerWidth / window.innerHeight, 0.1, 1000);
        const renderer = new THREE.WebGLRenderer({ antialias: true, alpha: true });
        
        renderer.setSize(window.innerWidth, window.innerHeight);
        renderer.setPixelRatio(Math.min(window.devicePixelRatio, 2));
        container.appendChild(renderer.domElement);

        // Code Hexagon / Abstract Processor
        const geometry = new THREE.IcosahedronGeometry(2, 1);
        const material = new THREE.MeshPhongMaterial({
            color: 0x6366f1,
            wireframe: true,
            transparent: true,
            opacity: 0.2,
            shininess: 100
        });
        
        const coreGeometry = new THREE.IcosahedronGeometry(1.2, 0);
        const coreMaterial = new THREE.MeshPhongMaterial({
            color: 0x06b6d4,
            emissive: 0x06b6d4,
            emissiveIntensity: 0.5,
            flatShading: true
        });

        const wireframe = new THREE.Mesh(geometry, material);
        const core = new THREE.Mesh(coreGeometry, coreMaterial);

        const group = new THREE.Group();
        group.add(wireframe);
        group.add(core);
        scene.add(group);

        const light = new THREE.DirectionalLight(0xffffff, 1);
        light.position.set(5, 5, 5);
        scene.add(light);
        scene.add(new THREE.AmbientLight(0x404040));

        camera.position.z = 5;

        // Animation
        const animate = () => {
            requestAnimationFrame(animate);
            group.rotation.x += 0.003;
            group.rotation.y += 0.005;
            wireframe.rotation.z += 0.002;
            
            const time = Date.now() * 0.001;
            core.scale.set(
                1 + Math.sin(time) * 0.05,
                1 + Math.sin(time) * 0.05,
                1 + Math.sin(time) * 0.05
            );
            
            renderer.render(scene, camera);
        };

        animate();

        // Handle Resize
        window.addEventListener('resize', () => {
            camera.aspect = window.innerWidth / window.innerHeight;
            camera.updateProjectionMatrix();
            renderer.setSize(window.innerWidth, window.innerHeight);
        });

        this.scenes.background = { scene, camera, renderer };
    }

    /**
     * Initialize micro-reward Success Sphere
     */
    initSuccessSphere(containerId) {
        const container = document.getElementById(containerId);
        if (!container) return;

        const width = container.clientWidth;
        const height = container.clientHeight;

        const scene = new THREE.Scene();
        const camera = new THREE.PerspectiveCamera(75, width / height, 0.1, 1000);
        const renderer = new THREE.WebGLRenderer({ antialias: true, alpha: true });
        
        renderer.setSize(width, height);
        container.appendChild(renderer.domElement);

        const geometry = new THREE.SphereGeometry(1, 32, 32);
        const material = new THREE.MeshPhongMaterial({
            color: 0x10b981,
            emissive: 0x10b981,
            emissiveIntensity: 0.8,
            shininess: 100
        });

        const sphere = new THREE.Mesh(geometry, material);
        scene.add(sphere);

        const light = new THREE.PointLight(0xffffff, 1, 100);
        light.position.set(2, 2, 2);
        scene.add(light);

        camera.position.z = 2.5;

        const animate = () => {
            requestAnimationFrame(animate);
            sphere.rotation.y += 0.05;
            sphere.rotation.x += 0.02;
            
            // Pulse effect
            const time = Date.now() * 0.005;
            sphere.scale.setScalar(1 + Math.sin(time) * 0.1);
            
            renderer.render(scene, camera);
        };

        animate();
        this.scenes.success = { scene, camera, renderer };
    }

    /**
     * Cleanup and dispose Three.js objects
     */
    dispose() {
        Object.values(this.scenes).forEach(sceneObj => {
            sceneObj.renderer.dispose();
            // Free up geometries and materials (basic implementation)
        });
        this.scenes = {};
    }
}

// Global instance
window.aces3D = new ACES_3D();
