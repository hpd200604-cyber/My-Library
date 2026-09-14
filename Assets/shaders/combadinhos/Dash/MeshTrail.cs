using System.Collections;
using UnityEngine;
using UnityEngine.InputSystem;
using System.Collections;
using UnityEngine;
using UnityEngine.InputSystem;

public class MeshTrail : MonoBehaviour
{
    public float activeTime = 2f;

    [Header("Trail")]
    public float meshRefreshRate = 0.2f;
    public Material trailMaterial;

    private bool isTrailActive;
    private SpriteRenderer[] spriteRenderers;

    [SerializeField] private InputActionReference jumpAction;



    private void OnEnable()
    {
        jumpAction.action.Enable();
    }

    private void OnDisable()
    {
        jumpAction.action.Disable();
    }

    void Update()
    {
        if (jumpAction.action.WasPressedThisFrame() && !isTrailActive)
        {
            isTrailActive = true;
            StartCoroutine(ActiveTrail(activeTime));
        }
    }

    IEnumerator ActiveTrail(float timeActive)
    {
        spriteRenderers = GetComponentsInChildren<SpriteRenderer>();

        while (timeActive > 0)
        {
            timeActive -= meshRefreshRate;

            for (int i = 0; i < spriteRenderers.Length; i++)
            {
                GameObject gOBJ = new GameObject("AfterImage");

                SpriteRenderer newSprite = gOBJ.AddComponent<SpriteRenderer>();

                // Copia o sprite atual
                newSprite.sprite = spriteRenderers[i].sprite;

                // Copia propriedades importantes
                newSprite.flipX = spriteRenderers[i].flipX;
                newSprite.flipY = spriteRenderers[i].flipY;
                newSprite.sortingLayerID = spriteRenderers[i].sortingLayerID;
                newSprite.sortingOrder = spriteRenderers[i].sortingOrder - 1;

                // Material do efeito
                newSprite.material = trailMaterial;

                // Copia a transformação
                gOBJ.transform.position = spriteRenderers[i].transform.position;
                gOBJ.transform.rotation = spriteRenderers[i].transform.rotation;
                gOBJ.transform.localScale = spriteRenderers[i].transform.lossyScale;

                // Destrói a cópia depois de um tempo
                Destroy(gOBJ, activeTime);
            }

            yield return new WaitForSeconds(meshRefreshRate);
        }

        isTrailActive = false;
    }
}