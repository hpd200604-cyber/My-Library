using UnityEngine;
using UnityEngine.InputSystem;



public class moveteste : MonoBehaviour
{
    [SerializeField] private InputActionReference moveAction;
    [SerializeField] private float speed = 5f;

    private void OnEnable()
    {
        moveAction.action.Enable();
    }

    private void OnDisable()
    {
        moveAction.action.Disable();
    }

    private void Update()
    {
        float input = moveAction.action.ReadValue<Vector2>().x;

        transform.position += Vector3.right * input * speed * Time.deltaTime;
    }
}
