Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797623407;
	b=EW2gL1B29S8pUqp7jTh7G9gvkEMUl8I2m9WC9tsH6hTKEYFbEsJgR/jpx3XRsjtqxcbT
	 GOYNQABdfke+ZLLusBh32T98Opos6zX+RBzYsoTi6SbosKUVPX40EZEc2EqydizELjNoK
	 28oEDh/KagZpIuXuv/YkwFDuTBo+23uhyC1qeDsyK6kOXO9nb1WrjNXtenHfTCSA4bMSF
	 aCcmxju2WyMF1iUzd3QiDAo9iyzpsYKO+llkZCUETt082TJ5gy/Lyeb1jsgRPPbffF1FW
	 Nj4S7pMGYIP8b4WLOggJqNVFlporKBxdW+f7aFwmonciF6hFFP6LPy/N66Y6E/N5u9Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797623407;
	h=Received:DKIM-Signature:Received:Content-Type:MIME-Version:
	 Content-Transfer-Encoding:Subject:From:Message-Id:Date:References:
	 In-Reply-To:To:Cc;
	bh=Z1Xz6m6Ml7uKbTwCQVbBPX2Ulbsq2qWj1C21SR9wQis=;
	b=G7scvEW4Hb3U/VH971o9UAZ/AH3U31Q4qR8/gAnx6gqdxplfFegGLUMefi5RqOQyf6il
	 c2njCKLwMDeX21Pmuh3tRqAzgsE/LWOTXrAU204/Z++5J6Ify2lGIL/RMJw2Pqx6bkGcm
	 6LRsJLe2CK4TqUjXmezClvisac9mm6pkZ6sEojEgdu5zp4h6XOFAh8PihsBkrVgJpalGg
	 0pwUXEc1hS3cL3sJn7qpzMQPGcxwBF8JwV7EbYDff+1mZzi+0T0MgAqlpt/1raMbBgOpO
	 p7R9F2HU2Irt62bcAEaeL54gUxAdHsqB3maSUm3Ta5Gw+VbgRYUFeilzSrOuMhSK/wg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=ok4l2UlA;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id F04FE606A32D;
	Fri, 18 Dec 2026 19:50:06 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=ok4l2UlA
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 7A8FC1F000D9;
	Fri, 18 Dec 2026 19:50:06 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797623406;
	bh=Z1Xz6m6Ml7uKbTwCQVbBPX2Ulbsq2qWj1C21SR9wQis=;
	h=Subject:From:Date:References:In-Reply-To:To:Cc;
	b=ok4l2UlAxJSXEYbKd9ThCmxADVo92GIXT2B7nhLO+wXil7eEriDHH3plmrB4wkLV9
	 zOvUHhkMNNRcrKFE+5L19tgijrKpKLmHYl89ITgPtZh1z9uBsIsU+ATqy/SZ/LqPaq
	 nzRZaYrWwAutklvxTIj2zZIo2FstYGMSm4mPZzwH1dJ4Zz1fMJPm2pmrFZPGneG0Dg
	 2m0G46qEz4RM7iCU07+F4wt8u7iivMYHFbT8nZGN91Goo7ctj3HCbv5hY4doo6HdAD
	 XXOANnBmJCSAwLxOEOZAUt8UBwMPU2zzna3A0Iq4dJktpX927CIHf7Wx2h+TknbZZm
	 AdtAQd5A2/NKw==
Received: from [10.30.226.235] (localhost [IPv6:::1])
	by aws-us-west-2-korg-oddjob-rhel9-1.codeaurora.org (Postfix) with ESMTP id 6FBBA392ED4D;
	Fri, 18 Dec 2026 19:50:06 +0000 (UTC)
Content-Type: text/plain; charset="utf-8"
X-Mailing-List: mptcp@lists.linux.dev
List-Id: <mptcp.lists.linux.dev>
List-Post: <mailto:mptcp@lists.linux.dev>
List-Help: <mailto:mptcp+help@lists.linux.dev>
List-Subscribe: <mailto:mptcp+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:mptcp+unsubscribe@lists.linux.dev>
List-Owner: <mailto:mptcp+owner@lists.linux.dev>
Precedence: list
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
Subject: Re: [PATCH net] mptcp: pm: reset MPC endpoint ID after flush
From: patchwork-bot+netdevbpf@kernel.org
Message-Id: 
 <179762340525.1922018.17182182680617185213.git-patchwork-notify@kernel.org>
Date: Fri, 18 Dec 2026 19:50:05 +0000
References: <179667007695.285824.12551496470670154530@skku.edu>
In-Reply-To: <179667007695.285824.12551496470670154530@skku.edu>
To: Kyuwon Cho <kyuwon.cho@skku.edu>
Cc: matttbe@kernel.org, martineau@kernel.org, geliang@kernel.org,
 davem@davemloft.net, edumazet@kernel.org, kuba@kernel.org, pabeni@redhat.com,
 willemb@google.com, horms@kernel.org, kalpan.jani@mpiricsoftware.com,
 netdev@vger.kernel.org, mptcp@lists.linux.dev

Hello:

This patch was applied to netdev/net.git (main)
by Jakub Kicinski <kuba@kernel.org>:

On Tue,  8 Dec 2026 05:47:11 +0900 you wrote:
> The in-kernel path manager keeps mpc_endpoint_id after flushing its
> endpoints. A newly added endpoint can reuse that ID even though it is
> unrelated to the initial subflow. Deleting the new endpoint then translates
> its ID to 0 and sends RM_ADDR for ID 0.
> 
> Reset mpc_endpoint_id after all addresses and subflows have been flushed,
> together with the other per-connection endpoint state.
> 
> [...]

Here is the summary with links:
  - [net] mptcp: pm: reset MPC endpoint ID after flush
    https://git.kernel.org/netdev/net/c/b70a1c40bd71

You are awesome, thank you!
-- 
Deet-doot-dot, I am a bot.
https://korg.docs.kernel.org/patchwork/pwbot.html


