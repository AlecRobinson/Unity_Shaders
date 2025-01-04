using System.Collections;
using System.Collections.Generic;
using UnityEngine;

public class IncreaseTime : MonoBehaviour
{
    public GameObject rayMarchCube;
    
    // Start is called before the first frame update
    void Start()
    {
        
    }

    // Update is called once per frame
    void Update()
    {
        rayMarchCube.GetComponent<Renderer>().material.SetFloat("_CustomTime", Time.time + Time.deltaTime);
    }
}
