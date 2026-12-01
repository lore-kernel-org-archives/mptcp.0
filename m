Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796116808;
	b=s+avcA7GGsFZVgv78mAtXkOAmeiPrT//QqP7n9g7THOBKGRC/xub21KmTguUiQ/VCpwD
	 4yDghqMVZ43AR7JU4Ljxji0Tsb/RnNlZ14LNcyXiXfDXehAaGj2bHT88EQwUH5+XVaLWc
	 XCqI7PF/eC5hk4AZyFMt1VFeIWaeca84M7smNxJ7Z950yUdU+PjgLJLJelQKabfDBHeW5
	 8k87hZo+RLagWJCkfA+46HZpvsYhjYbb81PDP7nOejxHRTnaJm7QQ6yFG5CGJ11Bx+H1W
	 ihfNrlxjY3vW+Ont+UVS4OpqBLzWRIet3PxSrjJ/tbKCPoz5e76i85xD9fq6EMVCDgA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796116808;
	h=Received:DKIM-Signature:Received:Content-Type:MIME-Version:
	 Content-Transfer-Encoding:Subject:From:Message-Id:Date:References:
	 In-Reply-To:To:Cc;
	bh=qvYzXCPwPdb5sXJBm1aACtJi0jcW58Ukd5QwFSTJxPY=;
	b=JzeYIfTyR4yXBy5rhzviuv7FXCY0RkFwjlux10rwapwSaPxAxrwljqa51tOPjiKZYW4J
	 Zo7OZjVj6hopMUlQESOJpt8MCAbJSDJArgt7gNvzFGXH39wCoZVrqhF0Dk409EQLWliDs
	 z59kHpvJajiBxgZiprs6YXHTZiGXehTJ+4+OAaoFgfcaHJzz/jwCiXRz6H29P1Wh5ayAe
	 jsg5XAfLUa7Tbutl5frS57wmLuCtJuEub2xXE189n+FKfVQ9Ola2OhpmlPxrijvX6PweW
	 1vvknhxvCKWDmYkmyxhBnrQEBjh3/c4IfNennq8UM+vf/3/7axzcJHbTtPbeBRNAxxQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=ksLN4Y0E;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 74B5B606A31A;
	Tue,  1 Dec 2026 09:20:08 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=ksLN4Y0E
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 00C1E1F000C1;
	Tue,  1 Dec 2026 09:20:08 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796116808;
	bh=qvYzXCPwPdb5sXJBm1aACtJi0jcW58Ukd5QwFSTJxPY=;
	h=Subject:From:Date:References:In-Reply-To:To:Cc;
	b=ksLN4Y0EJLM6uWDYYIPBCyBvBb8YYkEeIgIpIuM4DHDtfNWed3AlmibiiMh37D3Qz
	 vTpp2t7v4gZY1WNg3QMfpB2lZ6Mp+5VIEep3u6YO18I2FcN3CAX0r9wnw/mbZBuVsC
	 6sYp0fP+VlRfe/CSOTgzzEL1ZnWiUoZ75MTsRiSlluPtjy1EYbZ3nT0d/e3jo5gNif
	 YiFsEb/lq7j06xJ4VFKkP0gybEQjoF8GzVdh2QKfjoa7UUY1WwMhG/RbyiU8l1zqN5
	 /PU10B+YGCWVJAJeTw7IRsIIwbWCD8AfodDwoqpicOjAe4c4mxR/47oo1lTsVmhvQw
	 8YKfrZ+0woFcA==
Received: from [10.30.226.235] (localhost [IPv6:::1])
	by aws-us-west-2-korg-oddjob-rhel9-1.codeaurora.org (Postfix) with ESMTP id EB95238068C0;
	Tue,  1 Dec 2026 09:20:07 +0000 (UTC)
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
Subject: Re: [PATCH net 00/10] mptcp: misc fixes for v7.4-rc5
From: patchwork-bot+netdevbpf@kernel.org
Message-Id: 
 <179611680675.134962.818359084118093022.git-patchwork-notify@kernel.org>
Date: Tue, 01 Dec 2026 09:20:06 +0000
References: 
 <20261123-net-mptcp-misc-fixes-7-4-rc5-v1-0-278042217e8d@kernel.org>
In-Reply-To: 
 <20261123-net-mptcp-misc-fixes-7-4-rc5-v1-0-278042217e8d@kernel.org>
To: Matthieu Baerts <matttbe@kernel.org>
Cc: edumazet@kernel.org, davem@davemloft.net, kuba@kernel.org,
 pabeni@redhat.com, willemb@google.com, horms@kernel.org,
 martineau@kernel.org, geliang@kernel.org, cpaasch@openai.com, fw@strlen.de,
 netdev@vger.kernel.org, mptcp@lists.linux.dev, dcaratti@redhat.com,
 mason@kernel.org, stable@vger.kernel.org, ncardwell@google.com,
 kuniyu@google.com, imv4bel@gmail.com, josef@toxicpanda.com, kafai@fb.com,
 daniel@iogearbox.net, ast@kernel.org, martin.lau@kernel.org,
 bpf@vger.kernel.org

Hello:

This series was applied to netdev/net.git (main)
by Paolo Abeni <pabeni@redhat.com>:

On Mon, 23 Nov 2026 14:24:48 +0100 you wrote:
> Here are some unrelated fixes:
> 
> - Patches 1-2: drain the queues of a TCP or MPTCP socket when listen()
>   fails, not to leak sockets and their netns. Fixes for v4.4 and v5.11.
> 
> - Patch 3: clear inet_opt in the child of an IPv6 listener, to avoid a
>   double free with SELinux and NetLabel. A fix for v5.6.
> 
> [...]

Here is the summary with links:
  - [net,01/10] tcp: drain the queues of a listen() that fails
    https://git.kernel.org/netdev/net/c/90fecf474972
  - [net,02/10] mptcp: drain the queues of a listen() that fails
    https://git.kernel.org/netdev/net/c/767e6df88441
  - [net,03/10] mptcp: clear inet_opt in the child of an IPv6 listener
    https://git.kernel.org/netdev/net/c/0eee4a53c8b2
  - [net,04/10] mptcp: fix use-after-free of the subflow context on the delegated list
    https://git.kernel.org/netdev/net/c/308bf0d44e1d
  - [net,05/10] mptcp: leave an orphan's DATA_FIN to the worker
    https://git.kernel.org/netdev/net/c/7f1c51dce304
  - [net,06/10] mptcp: don't leak an orphan when the PM closes its last subflow
    https://git.kernel.org/netdev/net/c/78289c2e39ef
  - [net,07/10] net: add __sk_net_refcnt_upgrade() with a GFP mask
    https://git.kernel.org/netdev/net/c/fc9aa6e5c0fa
  - [net,08/10] mptcp: pm: don't let listeners pin their netns
    https://git.kernel.org/netdev/net/c/724ee40d2dda
  - [net,09/10] mptcp: initialize drop_req in subflow_init_req()
    https://git.kernel.org/netdev/net/c/ff3a60db8ee8
  - [net,10/10] tcp: do not pass a BPF reqsk to an MPTCP listener
    https://git.kernel.org/netdev/net/c/84050f6a6892

You are awesome, thank you!
-- 
Deet-doot-dot, I am a bot.
https://korg.docs.kernel.org/patchwork/pwbot.html


