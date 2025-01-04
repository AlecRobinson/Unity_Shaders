using System.Collections;
using System.Collections.Generic;
using UnityEngine;

public class AnimationScript : MonoBehaviour
{
    public Animator HatchController;
    public Animator BowlController;
    AnimationClip[] hatchClips;
    public bool inAnimation;

    public float waitTime;
    public float startTime;

    public bool cameraAtTable = false;
    public bool noodlesOnTable = false;

    public GameObject bowl;

    private void Start()
    {
        //Collecting the hatch animation clips
        hatchClips = HatchController.runtimeAnimatorController.animationClips;
    }


    private void Update()
    {
        if (cameraAtTable && !noodlesOnTable)  //Only animate if the player is at the table
        {
            if (Input.GetKeyDown(KeyCode.Space) && !inAnimation)        //Animate if space has been pressed
            {
                if (!HatchController.GetBool("OpenHatch"))
                {
                    HatchController.SetBool("OpenHatch", true);     //Start hatch animation
                    waitTime = hatchClips[0].length / 2;
                    startTime = Time.time;

                    inAnimation = true;
                }
            }

            if (inAnimation)    
            {
                if ((Time.time - waitTime) >= startTime)            //Half way through hatch movment slide the bowl
                {
                    BowlController.SetBool("SlideBowl", true);
                }

                //Finshed all animation
                if (Time.time - (waitTime * 3) >= startTime)
                {
                    inAnimation = false;
                    HatchController.SetBool("OpenHatch", false);
                    noodlesOnTable = true;
                }
            }
        }

        if (cameraAtTable && noodlesOnTable)  //Player wants to eat noodles
        {
            if (Input.GetKeyDown(KeyCode.E))
            {
                Instantiate(bowl, BowlController.gameObject.transform.position, BowlController.gameObject.transform.rotation);
                Destroy(BowlController.gameObject);
            }
        }
    }
}
