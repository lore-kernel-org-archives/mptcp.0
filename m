Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797698433;
	b=xKca2kXL7Dr/If6r7jhoxuMtOWhWEcs4IzDk3e1Nqj0JFxora3KGdYQ21+hsre5EFb4h
	 6DBSSC9xEtJ7E9lSH77Ey38mNtUREQxZxt215c8dFX47AWah0LU+vVND5lz8HzF1ODd15
	 QJASLWkYv0jLKtJzHLGQFAM0DaIaIK5pwzZTstFMKDkNa7UAJ/8Za/hxHOl5f9RY93NuY
	 S0pBN+ZNT9hqoUDkBZoKvkfYy8FRIPe4G+zz6C00p1Vi2UBwceLTXrkLV/IeVVLeqgZtR
	 mTS4ZqErz7yCKET4l77vYY+bCy/iuryRMytioPqiD/l6miVsJz3t6Krac7d5Nv/jxeA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797698433;
	h=Received:DKIM-Signature:Received:Content-Type:MIME-Version:
	 Content-Transfer-Encoding:Subject:From:Message-Id:Date:References:
	 In-Reply-To:To:Cc;
	bh=JJYDOa7NXFXAYB0msJnq30HsJPB9bRELQ8onpGKIo4Q=;
	b=KY0WYyAaAiyy3JfTBiJlhjkbk/6GwgAeRYXdoqBrmvLunnmN1maMdg+8HGqebs81ilUq
	 mB06MPPh2VHeshmxVW7FzXCzUQVLJKD/t8oR416He3dSdCrcrR+WEyvY1B3VOA/Q5NoNU
	 9aYFZOwHY301nylc41ZiD01XkY7HG8jmhCkL4b79ZX336ScRTet0GOzzj1145kRDe+AQq
	 LT/2A+V8vRlrWXchlWC/QR+gUGH+8QKQtY4jn5r3n54Bjc78S62Ycj9g8HVS0WroMYbE8
	 IDdThNIR43c93JkG4/9O4tppBT7FXJRadS4OC3cb02DC2uZeQkjvOcroPkUmfGY+OJw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=ikMnECXz;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 594C5606A32F;
	Sat, 19 Dec 2026 16:40:33 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=ikMnECXz
Received: by smtp.kernel.org (Postfix) with ESMTPSA id F31DC1F000D9;
	Sat, 19 Dec 2026 16:40:32 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797698433;
	bh=JJYDOa7NXFXAYB0msJnq30HsJPB9bRELQ8onpGKIo4Q=;
	h=Subject:From:Date:References:In-Reply-To:To:Cc;
	b=ikMnECXzhmxYksFbsSb39bzDj24DEy1xQCfEA0wCPgmUgsJKGDQADf+2JM8PA/FRF
	 XveldGePF0C65FD/4ein4hyBaZxVE3ykR/RHLsOlysuIwnavF0YVEGaKZhLZuOA4sy
	 fM4ulXL9oRm4boQocDOlcezqNEUQ++jFjOEniWAkgB+4cxbmu0IfGg8Z4q81jq88sT
	 fcJUvF35+kWa4lgd5kIgABUVZKUoExXmBhCHsw4tznx21efXM5DbQM5/1SS3Tzvowh
	 gjfEfNwp2q8H8J1wgXJiS7VXsfr2jgXG9hJbZDCGf1PfKg9F1YY9WDBWDjddKMnnn3
	 PNYS9L8pZ/A0A==
Received: from [10.30.226.235] (localhost [IPv6:::1])
	by aws-us-west-2-korg-oddjob-rhel9-1.codeaurora.org (Postfix) with ESMTP id E9C9C39D0C2D;
	Sat, 19 Dec 2026 16:40:32 +0000 (UTC)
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
Subject: Re: [PATCH net-next 00/13] mptcp: misc non-urgent fixes for v7.5
From: patchwork-bot+netdevbpf@kernel.org
Message-Id: 
 <179769843155.2390732.2723439358020893285.git-patchwork-notify@kernel.org>
Date: Sat, 19 Dec 2026 16:40:31 +0000
References: 
 <20261214-net-next-mptcp-misc-non-urgent-fixes-7-5-v1-0-93da7d8d2e37@kernel.org>
In-Reply-To: 
 <20261214-net-next-mptcp-misc-non-urgent-fixes-7-5-v1-0-93da7d8d2e37@kernel.org>
To: Matthieu Baerts (NGI0) <matttbe@kernel.org>
Cc: martineau@kernel.org, geliang@kernel.org, davem@davemloft.net,
 edumazet@kernel.org, kuba@kernel.org, pabeni@redhat.com, willemb@google.com,
 horms@kernel.org, fw@strlen.de, netdev@vger.kernel.org,
 mptcp@lists.linux.dev, josef@toxicpanda.com, shuah@kernel.org,
 linux-kselftest@vger.kernel.org, llleigoing@gmail.com, qiang.zhang@linux.dev

Hello:

This series was applied to netdev/net-next.git (main)
by Willem de Bruijn <willemb@google.com>:

On Mon, 14 Dec 2026 19:47:10 +0100 you wrote:
> Here are some unrelated fixes, for issues mostly found by code
> inspection or during reviews. They are not urgent, and can be backported
> if it is easy to do so:
> 
> - Patch 1: clear the error of the previous connection on connect(), as
>   TCP does, not to report it for the new one. A fix for v5.17.
> 
> [...]

Here is the summary with links:
  - [net-next,01/13] mptcp: clear sk_err on connect(), as TCP does
    https://git.kernel.org/netdev/net-next/c/0f659e1b7d6c
  - [net-next,02/13] mptcp: clear DEFER_CONNECT on disconnect
    https://git.kernel.org/netdev/net-next/c/d000742810eb
  - [net-next,03/13] mptcp: no fastclose reset from SYN_SENT subflows
    https://git.kernel.org/netdev/net-next/c/8276d2be2c5c
  - [net-next,04/13] mptcp: fastopen: keep listeners and connections
    https://git.kernel.org/netdev/net-next/c/1a89a45c29bb
  - [net-next,05/13] mptcp: don't inherit fastopening from a listener
    https://git.kernel.org/netdev/net-next/c/6b0fa383da17
  - [net-next,06/13] mptcp: count a listener once when listen() is called again
    https://git.kernel.org/netdev/net-next/c/071a04551eff
  - [net-next,07/13] mptcp: don't charge a subflow twice when it joins during accept()
    https://git.kernel.org/netdev/net-next/c/d76ebb2e280a
  - [net-next,08/13] mptcp: pm: kernel: don't count signal+subflow ID 0 endp
    https://git.kernel.org/netdev/net-next/c/234ade080a34
  - [net-next,09/13] selftests: mptcp: join: check re-adding signal+subflow ID 0 endp
    https://git.kernel.org/netdev/net-next/c/2b4ce0934f6a
  - [net-next,10/13] mptcp: add missing memory barriers for rcv_data_fin_seq
    https://git.kernel.org/netdev/net-next/c/3adc3ae10b22
  - [net-next,11/13] mptcp: exclude MSG_PEEK from receive buffer autotuning
    https://git.kernel.org/netdev/net-next/c/05bc65dc77eb
  - [net-next,12/13] mptcp: add mptcp_inq() for SIOCINQ
    https://git.kernel.org/netdev/net-next/c/01695211d9f1
  - [net-next,13/13] mptcp: use SOCK_DONE in mptcp_inq_hint
    https://git.kernel.org/netdev/net-next/c/f22b11388d50

You are awesome, thank you!
-- 
Deet-doot-dot, I am a bot.
https://korg.docs.kernel.org/patchwork/pwbot.html


