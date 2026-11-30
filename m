Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796010635;
	b=JDOTlcf29VlrmG+WSu3WdIYaUwuJkevqbCtN37iHPqwIML+0I1SoSx06n0sFqHliJXPs
	 Dx/k+SKHrEalk8WVMi20s4jrCCJl1JkhrcNHBwQt9v2aBpAF+gePxIxZQNRQK6PZ1ZldE
	 ctxqkddzjA8Kn16LHNAegS+1bRHHkCgtwFPhGJXyNmcOLyuG3bf3KENt7O9Td3JjsUgC7
	 hNomPaY1ajQv8RHT3Q0asqfNxmfwt/c0DS4eVSzHWfmONXjNtMSsq/k2NsWKLlq6eqXV6
	 Ou7UQat37BwIlEWMSB8mYwfA3Myx1TB8BM2fdPQVNHacWKSOgfDHrzHFzWhw/Qkc7Mg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796010635;
	h=Received:DKIM-Signature:Received:Content-Type:MIME-Version:
	 Content-Transfer-Encoding:Subject:From:Message-Id:Date:References:
	 In-Reply-To:To:Cc;
	bh=LK5mjfhy1l1DIAC0iLSgzOSe3C9biUJTBu+hQIsZc7g=;
	b=TfvjKfqtzFMcomHSAMXYiAC9ouF1F6Ab12Cx5St1pJa8njSQheKh95c1YH6ofIEEIO2A
	 y0a0/ZvlDUYB8xwpGJ1Gkv1gkAtL1+GuwYoU7icFbl7BUxrQeGKHZYe58Wmsmxy43wufs
	 axm5dRSpoml7EmHjNKwiiKiAluAk0ivdrkc4vgE/BxXjzmLAcKiDmVZLYKbOijzHmZfIV
	 +VqUbTEA5ddzdaoWeWrmrKpnSnC+KRAEx83XHNME64dHu0IweMuMaXoT29lTkEd1lDUiE
	 1qzWQDUqjKVo/zZs+VX6PXd9tKuRaGkxtd5Nv8Zo6lmnFCjLBknv7dLevKP/guIDhLw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=QBfUmY8G;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B9CD7606A325;
	Mon, 30 Nov 2026 03:50:35 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=QBfUmY8G
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 424691F0089B;
	Mon, 30 Nov 2026 03:50:35 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796010635;
	bh=LK5mjfhy1l1DIAC0iLSgzOSe3C9biUJTBu+hQIsZc7g=;
	h=Subject:From:Date:References:In-Reply-To:To:Cc;
	b=QBfUmY8GQOubGT4cFOSO50PmCGLpdOKYIuHRy8u/x4nu6BZVYpJZw1TSaYaaaxiU5
	 KIp6PV3FadHaUNYdV1Ssw3Ti9g7vWmcHDc2opSXTKSUsCXxfZFlEnScmc0pQcUwbtw
	 0A6KxVmGrKboYwJS86wQy4CATKed2E1DAHOZpHLr72ZxQ/+GjiqQ9bpRSi8i4JWrPL
	 0rSkFxujN3Reh7qVeA07TRr1l5juF2DMvlSr1pUtmbYoFJZ5xdnwcxrBPdcn9uBbZ3
	 HuqwhSJOmvu35DIEbAONjeKEKzXtBhsQkQuqUeOBB889rfgEUZ4U/LWsAkuBjI7+Y5
	 OQUklKUJlQFfw==
Received: from [10.30.226.235] (localhost [IPv6:::1])
	by aws-us-west-2-korg-oddjob-rhel9-1.codeaurora.org (Postfix) with ESMTP id 346B6392EA7F;
	Mon, 30 Nov 2026 03:50:35 +0000 (UTC)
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
Subject: Re: [PATCH net-next v4 0/2] tcp/mptcp: prevent blackhole timeout
 arithmetic wraparound
From: patchwork-bot+netdevbpf@kernel.org
Message-Id: 
 <179601063374.3033121.5303754825383480209.git-patchwork-notify@kernel.org>
Date: Mon, 30 Nov 2026 03:50:33 +0000
References: <cover.1795424546.git.x-professor@outlook.com>
In-Reply-To: <cover.1795424546.git.x-professor@outlook.com>
To: Yingjie Wang <x-professor@outlook.com>
Cc: netdev@vger.kernel.org, mptcp@lists.linux.dev,
 linux-kernel@vger.kernel.org, corbet@lwn.net, skhan@linuxfoundation.org,
 rdunlap@infradead.org, linux-doc@vger.kernel.org, edumazet@kernel.org,
 ncardwell@google.com, gang.yan@linux.dev, kuniyu@google.com,
 davem@davemloft.net, kuba@kernel.org, pabeni@redhat.com, horms@kernel.org,
 matttbe@kernel.org, martineau@kernel.org, geliang@kernel.org,
 ycheng@google.com, weiwan@google.com, joel.granados@kernel.org

Hello:

This series was applied to netdev/net-next.git (main)
by Willem de Bruijn <willemb@google.com>:

On Mon, 23 Nov 2026 09:04:32 +0000 you wrote:
> The TCP Fast Open and MPTCP blackhole timeout calculations can wrap in
> 32-bit unsigned arithmetic, even on 64-bit kernels. With HZ=1000 and a
> 64-fold backoff, 67109 seconds becomes 8.7 seconds instead of about
> 50 days.
> 
> Compute both delays in u64, cap them at MAX_JIFFY_OFFSET, and limit both
> initial timeout sysctls to one day. The new input limits reject values
> that were previously accepted, so this series remains for net-next and
> is not intended for stable.
> 
> [...]

Here is the summary with links:
  - [net-next,v4,1/2] tcp: avoid wrapping Fast Open blackhole timeout
    https://git.kernel.org/netdev/net-next/c/bef93023805f
  - [net-next,v4,2/2] mptcp: avoid wrapping blackhole timeout
    https://git.kernel.org/netdev/net-next/c/2b19b98d5ea3

You are awesome, thank you!
-- 
Deet-doot-dot, I am a bot.
https://korg.docs.kernel.org/patchwork/pwbot.html


