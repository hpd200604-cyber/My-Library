
using UnityEngine;


[RequireComponent(typeof(MeshFilter))]
public class quadgenerator : MonoBehaviour
{
    Mesh mesh;

    Vector3[] vertices;
    int[] triangulos;

    // Start is called once before the first execution of Update after the MonoBehaviour is created
    void Start()
    {
    mesh = new Mesh();
    GetComponent<MeshFilter>().mesh= mesh;
    createdots();
    faces();
    updatemesh();
    
        
    }

    void createdots()
    {
        vertices = new Vector3[8];
        vertices[0] = new Vector3(0,0,0);
        vertices[1] = new Vector3(1,0,0);
        vertices[2] = new Vector3(1,1,0);
        vertices[3] = new Vector3(0,1,0);
        vertices[4] = new Vector3(0,0,1);
        vertices[5] = new Vector3(1,0,1);
        vertices[6] = new Vector3(1,1,1);
        vertices[7] = new Vector3(0,1,1);
    }

    void faces()
    {
        triangulos = new int []
        {
            2,1,0,
            3,2,0,

            4,5,6,
            4,6,7,

            7,6,2,
            2,3,7,

            0,1,5,
            0,5,4,

            6,5,1,
            2,6,1,

            7,3,0,
            7,0,4,



        };
         
        




    }

 private void OnDrawGizmos()
    {
        if (vertices == null)
        return;
        for (int i =0; i< vertices.Length ; i++)
        {
            
        Gizmos.DrawSphere(vertices[i],.1f);

        }


    }
void updatemesh()
    {
        mesh.Clear();
        mesh.vertices = vertices;
        mesh.triangles = triangulos;


    }



}
