using System.Collections;
using System.Collections.Generic;
using UnityEngine;

public class AnimationScript : MonoBehaviour
{
    public Animator HatchController;
    public Animator BowlController;
    AnimationClip[] hatchClips;
    AnimationClip[] bowlClips;
    public bool inAnimation;
    public bool bowlAnimation;

    public float waitTime;
    public float bowlWaitTime;
    public float startTime;
    public float bowlStartTime;

    private void Start()
    {
        //Collecting all animation clips
        hatchClips = HatchController.runtimeAnimatorController.animationClips;
        bowlClips = BowlController.runtimeAnimatorController.animationClips;
    }


    private void Update()
    {
        if (Input.GetKeyDown(KeyCode.Space) && !inAnimation)
        {
            if (!HatchController.GetBool("OpenHatch"))
            {
                HatchController.SetBool("OpenHatch", true);
                waitTime = hatchClips[0].length / 2;
                startTime = Time.time;
                
                inAnimation = true;
            }
        }

        if(inAnimation)
        {
            if ((Time.time - waitTime) >= startTime)
            {
                BowlController.SetBool("SlideBowl", true);
                //bowlWaitTime = bowlClips[0].length / 2;
                //bowlStartTime = Time.time;

                //bowlAnimation = true;
            }

            //Finshed all animation
            if (Time.time - (waitTime * 3) >= startTime)
            {
                inAnimation = false;
                HatchController.SetBool("OpenHatch", false);
            }
        }

        //if (bowlAnimation)
        //{
        //    //Finshed all animation
        //    if (Time.time - (bowlWaitTime) >= bowlStartTime)
        //    {
        //        Vector3 bowl = BowlController.gameObject.transform.position;
        //        bowlAnimation = false;
        //        BowlController.SetBool("SlideBowl", false);
        //        BowlController.gameObject.transform.position = bowl; 
        //    }
        //}
    }
}
