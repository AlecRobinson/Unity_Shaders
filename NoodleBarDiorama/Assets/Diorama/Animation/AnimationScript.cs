using System.Collections;
using System.Collections.Generic;
using UnityEngine;

public class AnimationScript : MonoBehaviour
{
    public Animator Controller;
    public bool inAnimation;
    
    void Update()
    {
        if (Input.GetKeyDown(KeyCode.Space) && inAnimation == false)
        {
            if (!Controller.GetBool("OpenHatch"))
            {
                Controller.SetBool("OpenHatch", true);
                inAnimation = true;
                Controller.SetBool("OpenHatch", false);
            }
        }
    }
}
