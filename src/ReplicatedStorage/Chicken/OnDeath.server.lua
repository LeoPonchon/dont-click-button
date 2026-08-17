



 function onDeath()
	script.Parent.Head.ded:Play()
	script.Parent.Head.Chicks:Stop()
end



 script.Parent.Humanoid.Died:connect(onDeath)