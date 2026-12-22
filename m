Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797968412;
	b=G74sOHcz2L4KdRNJ4V2WatGHWaauZJkd7yaNwOb2PnDOoxdiKR+dbB/KeGaqP/PH1eoP
	 QAXe0gPhe4ax64rQwU56URru4m9eIfN4lJMlKXXq+Eb6M4HwkbCDHBeOZpQhEUafnT2Ga
	 /mJTjbOQb9ZVqZ0ns0Pc6LwO8Mw5wxHoKzPpMl5kPvVdNvnozoZTWJQHwStko9zZk2S98
	 lra02dXxPDv1b1ctGWg7H7IhIsjM7iZ/IRVFHtxB1TttJQzMQfNQGME6dh3k0cY/fcIWl
	 Ve0rnK0jFKLZtLIe5WdYd6nqHnMad6Srzdc38noHBXgh7YxbchaGOfLVxYuxYKrZKgQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797968412;
	h=Received:DKIM-Signature:Received:Content-Type:MIME-Version:
	 Content-Transfer-Encoding:Subject:From:Message-Id:Date:References:
	 In-Reply-To:To:Cc;
	bh=u1bX0lu/2vM+/Bg7GbDQ84ArCdxVcsAqcQiIrMGzJMQ=;
	b=I/iKEWmUC5sZNnuaKZ608a7X6S1XNfxxIDNl07Htg2yiE0fyd20fLTSjeNpRMV+EE8sO
	 cVy7P8kDqV41BJ8Zd3P/jpHjVi/2JowjHJ2wlJ0/ybCD1eg0yPMVc3m5ETRlMpuyumN2F
	 b5hXNWt2T4JPgkLMcF0jYfCxZvjGNYBWASE9NdNC3ik/H1xnWB1yLH5XwEDrhKS8T0GCB
	 umFEBRnCaXiIXyj5ZNsX37bvYq3i2Pwt+H+NFbVt69xVND2B8TLo08zbh78Gml5+YVLlb
	 sgZRrlEKwDPhFtxzDWrw/6nSiObht5FcHP7oFAATwq4t0UnLHY3YYujWdROGD2EaZKg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=HotgGl3M;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 75FC3606A31A;
	Tue, 22 Dec 2026 19:40:12 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=HotgGl3M
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 015431F000D9;
	Tue, 22 Dec 2026 19:40:12 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797968412;
	bh=u1bX0lu/2vM+/Bg7GbDQ84ArCdxVcsAqcQiIrMGzJMQ=;
	h=Subject:From:Date:References:In-Reply-To:To:Cc;
	b=HotgGl3MC2qb8YcAqxkWsHKmbN2rZ6blkn7e9Dr4Vl7g0RzN/k+TIHSj8qd/qr22Y
	 +FpDFHpIV1bV1KYlEgs8GsOIXTO5r8MwiBs6xV+93hitL4KyUPkT1q3dGBYM0TNYxO
	 gWFW9fVy0fkWYhle8POF76FhSEsCUGQs1Puy58uSd5iR1XAwRk86z4XmQvYASLeQmS
	 +eC2qdA85ZlQZJRZP197lm7uUaAwzFPFefeZy7Q3uFyjwmL4yD5426Z5HNLV9JcTPv
	 IMQqEpijwl0NCQJG84V7y/3P/TrnFysGqkJSh+1H4Mr3hjkRzIMRvFHooVI572R5l5
	 ey8QVHW819SMw==
Received: from [10.30.226.235] (localhost [IPv6:::1])
	by aws-us-west-2-korg-oddjob-rhel9-1.codeaurora.org (Postfix) with ESMTP id E9E7F3808236;
	Tue, 22 Dec 2026 19:40:11 +0000 (UTC)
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
Subject: Re: [PATCH mptcp-net v2] mptcp: diag: do not dump a released subflow
 context
From: patchwork-bot+netdevbpf@kernel.org
Message-Id: 
 <179796841080.1162778.17689878164488322178.git-patchwork-notify@kernel.org>
Date: Tue, 22 Dec 2026 19:40:10 +0000
References: <20261221210317.1610900-1-matthewmckeever767@gmail.com>
In-Reply-To: <20261221210317.1610900-1-matthewmckeever767@gmail.com>
To: Matt McKeever <matthewmckeever767@gmail.com>
Cc: matttbe@kernel.org, martineau@kernel.org, geliang@kernel.org,
 davem@davemloft.net, edumazet@kernel.org, kuba@kernel.org, pabeni@redhat.com,
 willemb@google.com, horms@kernel.org, dcaratti@redhat.com,
 netdev@vger.kernel.org, mptcp@lists.linux.dev

Hello:

This patch was applied to netdev/net.git (main)
by Jakub Kicinski <kuba@kernel.org>:

On Mon, 21 Dec 2026 16:03:17 -0500 you wrote:
> inet_diag holds a reference on the subflow socket and fills its reply
> outside the hash lock. tcp_diag_get_aux() samples icsk_ulp_ops, then
> calls subflow_get_info(), which looks the subflow context up through
> icsk_ulp_data under RCU.
> 
> The subflow can be closed in between. tcp_cleanup_ulp() then calls
> subflow_ulp_release(), which releases the context with kfree_rcu() but
> leaves icsk_ulp_data pointing to it. If a grace period elapses before
> subflow_get_info() takes the RCU read lock, it reads the freed context
> and copies its content to the diag reply:
> 
> [...]

Here is the summary with links:
  - [mptcp-net,v2] mptcp: diag: do not dump a released subflow context
    https://git.kernel.org/netdev/net/c/a229aea7c95a

You are awesome, thank you!
-- 
Deet-doot-dot, I am a bot.
https://korg.docs.kernel.org/patchwork/pwbot.html


