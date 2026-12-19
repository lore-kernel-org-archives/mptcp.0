Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797638407;
	b=euDm2PWxT3X6M0bLVGLDU30UZhZJ4+b9aT5a5CagPmTxeMsuCSykeCW/T7SiPobqUcAc
	 TGJT2c73biTNG427lTj0j7EJAHlNGR9LRwCLjpxLgId7N/B9Km97qycT8IPteuegkAZW2
	 5Q5ThZuQQUd6zJW9EqzI6eh/dgQQw9Gc0p0i6kVaWGNFUgaMEL0EYV/6eWlZQvhOcQMKo
	 z+bZT3VuaWofHlHqIyNu/WrOReiWzHlyx6Qi5M7UD9jlwng1aRCe+3VR2GD4DKrA8Dpe2
	 yW4x0ZE5pI7lAH20g/Ek0bwpn9DekVZvYPvdrn2T35iQbVS1XFJu+RFU4tRKmbmnX5w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797638407;
	h=Received:DKIM-Signature:Received:Content-Type:MIME-Version:
	 Content-Transfer-Encoding:Subject:From:Message-Id:Date:References:
	 In-Reply-To:To:Cc;
	bh=o0TxwuKyuVCIxGAWdQH1Og2sa2pACbYfXDTcMUH8xig=;
	b=bfWNO85qDvhfsmJHvMMwmJmA6snUi4/J4fG9TfysbqaFIcdubOGAweyaQ+L2k5XjWS7k
	 94wvAqAO5ug4GPgVY1tzOeGjBV03Ifz7UInoOLOuwgZkPpSdMu5sjhhYvHNHQwxPedYgM
	 h+32rPhuSTZOjUvc8ORdUaIzo2qB4u4YVe7MjVPh9oKuByGRNYj8k6IStxIWcnbb63vUr
	 apklCugloSqcyllblAz/ciqD4YSPcad7zpRchbWB8IF2C8vJ3CGDD9JWvYkmrwfLH0nJq
	 cp9fDQ06XSTl9CPk0MOC6lmiOqnaSBZmDO4JSOV0vS+t9VFX075PKno6rPU83UV9hgw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=QPp944VM;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 48063606A32D;
	Sat, 19 Dec 2026 00:00:06 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=QPp944VM
Received: by smtp.kernel.org (Postfix) with ESMTPSA id BDFB01F000DA;
	Sat, 19 Dec 2026 00:00:06 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797638406;
	bh=o0TxwuKyuVCIxGAWdQH1Og2sa2pACbYfXDTcMUH8xig=;
	h=Subject:From:Date:References:In-Reply-To:To:Cc;
	b=QPp944VMACaaf4VhkYQZm7alwuTvSvga5DLOb/7Nsv/FnvUhm8B1INYmWdLZkIA3h
	 N11PXIWWEBodkUrliksgUeAGvmz9TK8lH6lvcn61fSy1KY5RSRnK+XiXB253nzyZcB
	 xyfMLBKMNLnXrZjL40O5GV8IXeCY4LXH4zIKWHcWd/VbgZIAqwjn5FNXtukMigiX5P
	 BeCzSunrbwp5zYamRv5wGS78oXT299XpIaJVRak5yq6XctRpFGsLsaQyJDnZ9Hveou
	 AM1Vi5Tl6TPTBiXB3ZswC7XHZQHwZgdX3Sds3oigwJ6SJvs2LXPWcnnw+KCK8QxWYA
	 GD4t4ZOIIjYAA==
Received: from [10.30.226.235] (localhost [IPv6:::1])
	by aws-us-west-2-korg-oddjob-rhel9-1.codeaurora.org (Postfix) with ESMTP id ACC6F39301A8;
	Sat, 19 Dec 2026 00:00:06 +0000 (UTC)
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
Subject: Re: [PATCH mptcp-next] selftests: mptcp: sockopt: mask ECN bits when
 comparing IP_TOS
From: patchwork-bot+netdevbpf@kernel.org
Message-Id: 
 <179763840525.2044710.15936450550841072680.git-patchwork-notify@kernel.org>
Date: Sat, 19 Dec 2026 00:00:05 +0000
References: <20261209075124.1872326-1-xiangzao@linux.alibaba.com>
In-Reply-To: <20261209075124.1872326-1-xiangzao@linux.alibaba.com>
To: Yuanhe Shu <xiangzao@linux.alibaba.com>
Cc: matttbe@kernel.org, martineau@kernel.org, geliang@kernel.org,
 davem@davemloft.net, edumazet@kernel.org, kuba@kernel.org, pabeni@redhat.com,
 willemb@google.com, horms@kernel.org, shuah@kernel.org, fw@strlen.de,
 netdev@vger.kernel.org, mptcp@lists.linux.dev,
 linux-kselftest@vger.kernel.org, linux-kernel@vger.kernel.org

Hello:

This patch was applied to netdev/net-next.git (main)
by Jakub Kicinski <kuba@kernel.org>:

On Wed,  9 Dec 2026 15:51:24 +0800 you wrote:
> test_ip_tos_sockopt() sets a random DSCP value (rand() & 0xfc) with
> setsockopt(IP_TOS) and expects getsockopt(IP_TOS) to return the same
> byte. For SOCK_STREAM sockets __ip_sock_set_tos() preserves the ECN
> bits already held by the socket.
> 
> mptcp_init_sock() marks the meta socket ECT through mptcp_ca_reset()
> -> tcp_assign_congestion_control() whenever the default congestion
> control sets TCP_CONG_NEEDS_ECN. That path does not consult
> net.ipv4.tcp_ecn. The returned TOS then carries ECN bits that were not
> part of the input, and the full-byte comparison fails:
> 
> [...]

Here is the summary with links:
  - [mptcp-next] selftests: mptcp: sockopt: mask ECN bits when comparing IP_TOS
    https://git.kernel.org/netdev/net-next/c/04af09fcb802

You are awesome, thank you!
-- 
Deet-doot-dot, I am a bot.
https://korg.docs.kernel.org/patchwork/pwbot.html


