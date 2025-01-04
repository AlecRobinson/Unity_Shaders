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


    void Update()
    {
        //Space to sit down. B to stand up.
        if (Input.GetKeyDown(KeyCode.Space) && atTable == false)
        {
            CameraMoveToTable();
        }
        if (Input.GetKeyDown(KeyCode.B) && atTable == true)
        {
            CameraMoveToFullRoom();
        }
    }

    //IEnumerator used to allow for smooth animation between positions
    public void CameraMoveToTable()
    {
        StartCoroutine(CameraMovement2());
    }
    public void CameraMoveToFullRoom()
    {
        StartCoroutine(CameraMovement3());
    }

    //Two movements. sitting at table and standing up in room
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
