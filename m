Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797129012;
	b=CrwOvpSeAA7ib6OnXuv0XTkXim5WGa6MwcBMDPzatcSxfCtL5abNGzNzkz6v1NdbFBi0
	 XIe+fOcW3AuMtGWP8EE+caLFFuztb2BKSPH0ziE3VnLlg7bxM1aBUKD+yrTyJF4PwHd04
	 cWg1d/dbBR0XsKbuKsemqjgG5aIXGCCXmGhwu/xD3AyANN/thchFbdsMzsyTV0mf4sJS1
	 yNVo5/ucIXZ67JOK9ZYp8RLJF1ZdJwQokIEo2vRUzB47FEJaMcF5sGFvY4V0KXqJ/HQp5
	 F9o8bmzMnkzY7ZFbBQuTqNyNaO7lg+c17SRmvaLiTJO6Ef2a54XaGPwgLUvhG7V5GfQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797129012;
	h=Received:DKIM-Signature:Received:Content-Type:MIME-Version:
	 Content-Transfer-Encoding:Subject:From:Message-Id:Date:References:
	 In-Reply-To:To:Cc;
	bh=D1iRGUDrbRW+P82BPNA9y1zhmzp9aP9RGALgEuspUX8=;
	b=3rA2Pm7RtijhjpCZqt0CB7qwOlHt+chH00kBVHA27ME5EUJivClu7qpCW5R2Ef+/9tBE
	 jtjh7hQTYjz4Dds+Ab3wJEK6emVN+hlNVWoPn1N79VvQdG7DyuVOBc2rH2nMhq7qPNDRt
	 W3eOY97UhNTa+qnJn7KGIJzKdzeyPMLMKcnaFa3hWW0l9dZBtmtWeqDL1AGrFWnBAniyK
	 DQgqJZYLCTTtkhw6sXhZtfEQES4XoSXnD0WU7C7VgdPAHLpaZhhPi2Z7h4L3o54PGqOf6
	 o0iG6xfhyLV5uB2DqvZIK4r2pqinBRlyEWVzLB6nZGckMUlxDComvVWzlwG2+mKqwLg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=NdnDh04C;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4E0B4606A682;
	Sun, 13 Dec 2026 02:30:12 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=NdnDh04C
Received: by smtp.kernel.org (Postfix) with ESMTPSA id DE7161F00936;
	Sun, 13 Dec 2026 02:30:11 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797129012;
	bh=D1iRGUDrbRW+P82BPNA9y1zhmzp9aP9RGALgEuspUX8=;
	h=Subject:From:Date:References:In-Reply-To:To:Cc;
	b=NdnDh04C3TISW5ohD+XkZunAm4u+6bv+UvQz3xNypsgV5C8DXD6fBHf+cyF5qg4Rx
	 7rajxS4thp1u/Tubx1cyx+i2YH1CspOZIEol0ivhiR9k+bYgJ3eifRGV+4FiV0aACw
	 /o1ZylPLkGZQ5NyKEXeFgWeonlKqQNVD68F94X8tgIWZeXfS83/+THMQx3VzrMYBpN
	 urh2Ol4BMEXdkQe5/uJfzoQGKyrrZ7Wd/KfcSVLCyoDtkjzAIwfgFeSuAJOvnQR9pz
	 9TULBSf6xcVyS69QV2emif1cGlEGu1HGWmsqwWb4dGnqlzO7/LK6IYFhCoP1+vClEr
	 HuNTblx5MbxhA==
Received: from [10.30.226.235] (localhost [IPv6:::1])
	by aws-us-west-2-korg-oddjob-rhel9-1.codeaurora.org (Postfix) with ESMTP id D3C1E3808236;
	Sun, 13 Dec 2026 02:30:11 +0000 (UTC)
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
Subject: Re: [PATCH net-next 00/10] mptcp: misc improvements for v7.5
From: patchwork-bot+netdevbpf@kernel.org
Message-Id: 
 <179712901039.1592911.16609826180958521815.git-patchwork-notify@kernel.org>
Date: Sun, 13 Dec 2026 02:30:10 +0000
References: 
 <20261204-net-next-mptcp-misc-feat-7-5-v1-0-1449de51adae@kernel.org>
In-Reply-To: 
 <20261204-net-next-mptcp-misc-feat-7-5-v1-0-1449de51adae@kernel.org>
To: Matthieu Baerts <matttbe@kernel.org>
Cc: martineau@kernel.org, geliang@kernel.org, davem@davemloft.net,
 edumazet@kernel.org, kuba@kernel.org, pabeni@redhat.com, willemb@google.com,
 horms@kernel.org, liyonglong@chinatelecom.cn, shuah@kernel.org, fw@strlen.de,
 netdev@vger.kernel.org, mptcp@lists.linux.dev,
 linux-kselftest@vger.kernel.org, josef@toxicpanda.com, quanyeyang@proton.me,
 rostedt@goodmis.org, mhiramat@kernel.org, mathieu.desnoyers@efficios.com,
 linux-trace-kernel@vger.kernel.org, gnoack3000@gmail.com

Hello:

This series was applied to netdev/net-next.git (main)
by Willem de Bruijn <willemb@google.com>:

On Fri, 04 Dec 2026 22:44:32 +0100 you wrote:
> Here are some unrelated improvements for MPTCP and its selftests:
> 
> - Patches 1-4: make sure RM_ADDR are not lost when receiving or sending
>   them, e.g. when they are close to each other or to an ADD_ADDR. These
>   are non-urgent fixes for issues found by code inspection or during a
>   review, that can be backported if needed.
> 
> [...]

Here is the summary with links:
  - [net-next,01/10] mptcp: pm: work on a copy of the received RM_ADDR list
    https://git.kernel.org/netdev/net-next/c/aafdae6001b4
  - [net-next,02/10] mptcp: pm: don't drop an RM_ADDR behind a pending one
    https://git.kernel.org/netdev/net-next/c/edcb09ba3de2
  - [net-next,03/10] mptcp: pm: don't drop an RM_ADDR because of an ADD_ADDR
    https://git.kernel.org/netdev/net-next/c/b36d27001bdc
  - [net-next,04/10] mptcp: pm: keep an RM_ADDR when computing the MSS
    https://git.kernel.org/netdev/net-next/c/87b331bd95fd
  - [net-next,05/10] mptcp: annotate lockless access to msk->scaling_ratio
    https://git.kernel.org/netdev/net-next/c/6bf39f2d44d5
  - [net-next,06/10] selftests: mptcp: join: dump stats with right title
    https://git.kernel.org/netdev/net-next/c/e56ccdf87292
  - [net-next,07/10] selftests: mptcp: sockopt: pass total bytes to do_getsockopts
    https://git.kernel.org/netdev/net-next/c/245ffef82e9d
  - [net-next,08/10] selftests: mptcp: sockopt: drop unreachable FIN accounting
    https://git.kernel.org/netdev/net-next/c/a635672270c8
  - [net-next,09/10] mptcp: add msk_is_mptcp() helper
    https://git.kernel.org/netdev/net-next/c/6ba919eaa739
  - [net-next,10/10] selftests: mptcp: print stats before socket closure
    https://git.kernel.org/netdev/net-next/c/15c6c81b31ea

You are awesome, thank you!
-- 
Deet-doot-dot, I am a bot.
https://korg.docs.kernel.org/patchwork/pwbot.html


