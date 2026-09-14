using UnityEngine;

public class rotation : MonoBehaviour
{

    [SerializeField] private float velocidade = 100f;

    private void Update()
    {
        transform.Rotate(Vector3.up * velocidade * Time.deltaTime);
    }
}

