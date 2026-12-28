Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798500608;
	b=fg+H/1eS+Hp1EkqlnZoLkxfupah2Xlp95oWc9mxdsFEyOYTqX7PBmjBtRcQCAuzZZm9I
	 7jhHb/RvG7ePHohyPuK+d6Ugv7qCwjiBGLxWJd/5w8Y3gRVVGGgq3+ipahJBsCatVRywt
	 Pb7HMXrOJ0ip2Xh/q2fSXVUg3XJ0TvJ8DCmENJ01aMzK4fhPqM9iVqT8t3J+azrhGNDZz
	 AfbH31dM0jqO12roW33v6yUsuZ4kJWJT8KOOOuHpnpSyNOwm56bvxm0Lyl7XxbpVa0fKl
	 wwJTSoLP3fKH5/Dc7sg4sXAHz2oRyFTbZWvd1e3RbBWiMNyHRFroDRXSuevyFeD8nRw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798500608;
	h=Received:DKIM-Signature:Received:Content-Type:MIME-Version:
	 Content-Transfer-Encoding:Subject:From:Message-Id:Date:References:
	 In-Reply-To:To:Cc;
	bh=agyPhuZP4RzERm9UVVu9qgBpACnpQlRi33PaGocnvlk=;
	b=dQkyWX051IM37PwkfvrPyCvs0IE7zk7TEQyeCj9zWnfnbNDI4w8Zin5JL485jv3vGQ/W
	 4Weg09St7L5su1Z32WrF7zZbzzo7elCrdwwutkm045clfvMbZzbQPV89gscyU5Y6kFCSw
	 dpa4YpiAuXEq5+QhgcNv3EoPrx9HUJ6+Mm8lo69P5kx9gr7XKpH/lv86a0ZuVHB8XSw9Z
	 P7tdIp4WE5I7axe09Xuyczp2zWI4KdxhGbwkzw6Bh7wOQI4xdLplMu+nwvz7vEB3X7vSF
	 gpTEpzxjlWi1YBQ4H5zlR9t4JkrYmQXgr4B0VSHEubUwRRzXxmQ8wngMAw64abRnFBg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b="lu2f/5PL";
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5F7FD606A68B;
	Mon, 28 Dec 2026 23:30:08 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=lu2f/5PL
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 0D44C1F000DB;
	Mon, 28 Dec 2026 23:30:08 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798500608;
	bh=agyPhuZP4RzERm9UVVu9qgBpACnpQlRi33PaGocnvlk=;
	h=Subject:From:Date:References:In-Reply-To:To:Cc;
	b=lu2f/5PLWZcKnSMrZSqaBELtA4bvtcVvW3o2HTDVCsHvAhpUZ5fa9qdGASIjqoEm6
	 JX8kswDivxOn/dGuxu3Z183KOx6l7q4X9vcrTgbJ4UwVUH6UtTJpEJlaeP5djg3lSl
	 wJhZPcFCvqNhgVoH7l9rzlq7OkjDPKWTaKiM2jdMRg2n3GDu7hvNZbRKbNIz0/X35w
	 k+gbkWg5DM5ZH/UzlenPNYLSb6iutYETreXEivN3ITx2CwOZwcVH6Ms2GwLWWNx2mN
	 F0xURKIoouFCHInfcu+85EStaIubjJFzTE/SsSwmbYi9PZbIchAvQ45YbICsh26GFC
	 M4U99moW3TtXw==
Received: from [10.30.226.235] (localhost [IPv6:::1])
	by aws-us-west-2-korg-oddjob-rhel9-1.codeaurora.org (Postfix) with ESMTP id F3F27393106A;
	Mon, 28 Dec 2026 23:30:07 +0000 (UTC)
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
Subject: Re: [PATCH net v2] mptcp: use refcount_inc_not_zero_acquire() in
 token
 lookups
From: patchwork-bot+netdevbpf@kernel.org
Message-Id: 
 <179850060654.2062503.7309398073027083410.git-patchwork-notify@kernel.org>
Date: Mon, 28 Dec 2026 23:30:06 +0000
References: <179790806013.1290947.14951420235894334852@otcaix.iscas.ac.cn>
In-Reply-To: <179790806013.1290947.14951420235894334852@otcaix.iscas.ac.cn>
To: Yang Wang <wangyang25@otcaix.iscas.ac.cn>
Cc: martineau@kernel.org, matttbe@kernel.org, geliang@kernel.org,
 mptcp@lists.linux.dev, netdev@vger.kernel.org, linux-kernel@vger.kernel.org

Hello:

This patch was applied to netdev/net.git (main)
by Jakub Kicinski <kuba@kernel.org>:

On Tue, 22 Dec 2026 02:54:20 +0000 you wrote:
> mptcp_token_get_sock() and mptcp_token_iter_next() call
> refcount_inc_not_zero() and immediately inspect socket fields such as
> msk->token and sock_net(sk). Using refcount_inc_not_zero_acquire()
> expresses the required acquire ordering before reading those fields.
> 
> Found by static analysis and manual code review. Not triggered at
> runtime and not tested on weakly ordered hardware.
> 
> [...]

Here is the summary with links:
  - [net,v2] mptcp: use refcount_inc_not_zero_acquire() in token lookups
    https://git.kernel.org/netdev/net/c/363daf2fa569

You are awesome, thank you!
-- 
Deet-doot-dot, I am a bot.
https://korg.docs.kernel.org/patchwork/pwbot.html


