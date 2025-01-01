using System.Collections;
using System.Collections.Generic;
using UnityEngine;
using static UnityEditor.SceneView;

public class CameraMovement : MonoBehaviour
{
    public Animator cameraMove;
    public AnimationScript otherAnimation;

    private bool atTable = false;

    private void Start()
    {
        otherAnimation = GetComponent<AnimationScript>();
    }

    // Update is called once per frame
    void Update()
    {
        if (Input.GetKeyDown(KeyCode.Space) && atTable == false)
        {
            CameraMoveToTable();
        }
        if (Input.GetKeyDown(KeyCode.B) && atTable == true)
        {
            CameraMoveToFullRoom();
        }
    }

    //IEnumerator used to allow for smooth animation between menus
    public void CameraMoveToTable()
    {
        StartCoroutine(CameraMovement2());
    }
    public void CameraMoveToFullRoom()
    {
        StartCoroutine(CameraMovement3());
    }

    IEnumerator CameraMovement2()
    {
        cameraMove.Play("CameraMoveTable");
        yield return new WaitForSeconds(1);
        atTable = true;
        otherAnimation.cameraAtTable = true;
    }
    IEnumerator CameraMovement3()
    {
        otherAnimation.cameraAtTable = false;
        cameraMove.Play("CameraMoveBack");
        yield return new WaitForSeconds(2);
        atTable = false;
    }
}
