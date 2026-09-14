using System.IO.Compression;
using Unity.VisualScripting;
using UnityEngine;

[RequireComponent(typeof(MeshFilter))]
public class meshgenerator : MonoBehaviour
{
    Mesh mesh;

    Vector3[] vertices;
    int[] triangulos;
    
    [SerializeField]int xsize;
    [SerializeField]int zsize;
    void Start()
    {
        mesh = new Mesh();
        GetComponent<MeshFilter>().mesh = mesh;
        createshape();
        updatemesh();    
        OnDrawGizmos();
         
    }
    void createshape()
    {
           
              vertices = new Vector3[(xsize + 1)*(zsize + 1)];  
              int i =0 ;
              for( int Z = 0; Z <= zsize ; Z++ )
        {
            for (int X = 0; X <= xsize ; X++)
            {
                vertices[i] = new Vector3(X,0,Z);
                i++;
            }
        }
            

            int vert =0;
            int tri = 0;   
            triangulos = new int [xsize * zsize * 6];     
          

        for( int Z = 0; Z < zsize ; Z++ )
        {
              for (int x = 0; x < xsize; x++)
            {
            triangulos[tri] = vert + 0;
            triangulos[tri + 1] =  vert +xsize + 1;
            triangulos[tri +2 ] = vert + 1;
            triangulos[tri +3] = vert + 1;
            triangulos[tri +4] = vert + xsize + 1;
            triangulos[tri +5] = vert + xsize + 2;
                vert++;
                tri += 6;
            }
            vert++;
        }
            

    }
    void updatemesh()
    {
        mesh.Clear();
        mesh.vertices = vertices;
        mesh.triangles = triangulos;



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

}
