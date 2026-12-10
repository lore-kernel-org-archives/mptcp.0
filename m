Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796943376;
	b=xtjPT3QN2b0EJgb1qfFldE3fm3TuFRXhR9uFmY3eGRSHEg5XVD2BR/0VB0y25Vm1XzcH
	 MI06UfhbN77DHg0/qYeGUq0gGV4pJa0mPpbUiRHBRJjVqAG2H0xEksSYAF7bjawrZaEwi
	 jtfZuGX7bUiawMep+ATw73yxBjYbjmsgtal6EArJbp4uDYAxZudqfGrRifas+9hGE9cDC
	 QXP5pVV+fWTiV7f/H0OmQen6WrfJQfFPY0KEbB1yVpd0kD98Es58IEfGZOOGzvyrsgEzW
	 K22RlUtCTfrMtFRtGWrQcrfkMbkhGW2d/GS+FoPAweRfxHDcnKBTOYoHVM6HfAUMZTg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796943376;
	h=Received:DKIM-Signature:Subject:From:To:Cc:Date:Message-ID:
	 In-Reply-To:References:X-sashiko-severity:Content-Type:
	 Content-Transfer-Encoding:MIME-Version;
	bh=HiaA823ZGvHZQ9tl2uMJCGXo3zsVCycy/hLZGxH+j2I=;
	b=viDPJxjT+CGOedBRt9ni5rIIW9p2Bu/djtI3gg+9p/Y0RsN+kRoKjGqUfF2Dcb1hnjtd
	 DVw2IjUQU4aOlGYNpFuhDpmxtN0616ciQ4H7BltVxrTobub7v+X3TPcNYLQ1EP7Jf3HUO
	 532gNqQFHBVtvGXM8lp5ve776CUuRcvglPZGX3TFGQOEoJkyUYLZJbDcoQE2EWYm48gom
	 WbXQqpHu+oOwGDZkANYYrkC8H3xReRotDNSxJzv4IpzOP5y0pHowXGv/ON7TIx6J7Ci8q
	 xbb9RIBiUe1GhjtbwF4apOWmMXJQ692gBSGUcctTbfZIavS7Um0GKDrTjTaVMVWj2/Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=a6RM1Bdp;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 003A9606A31A
	for <mptcp@lists.linux.dev>; Thu, 10 Dec 2026 22:56:16 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=a6RM1Bdp
Received: by smtp.kernel.org (Postfix) with ESMTPSA id A73921F00936;
	Thu, 10 Dec 2026 22:56:15 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796943375;
	bh=HiaA823ZGvHZQ9tl2uMJCGXo3zsVCycy/hLZGxH+j2I=;
	h=Subject:From:To:Cc:Date:In-Reply-To:References;
	b=a6RM1BdpU8mHvvilPNtA/qj/1Cms5PaecISPZvlPGmwAk9tIagBYUw6y6aPtD/JsP
	 eDDYH6YB49lkwr2yAK7NcWl1LIK3Ua3MguBR5Ymsh5fbG/OORjSeK93afF0zQFH6Bf
	 DQSp5atCo4tuuDnF4Fvsgv8rH4il2+gpSEEIXnlQcUNClVoj925ZbkN9qnrEDZLJsO
	 DGPyBXMhkKU4/abYcLi53H5XnXgI/VvV5JRjPpZ2+NLkDGX9LvcogNoFgxsFWsuBCL
	 o+9Q8k2PnXhkzbIbsnhgeBHuWAquUR7/a5qTvAY5QdONDV/d/G6Ta1KE2SWDC8/ur3
	 egz7HJEU6BjOQ==
Subject: Re: [PATCH mptcp-next v14 03/11] mptcp: remove redundant orig_offset
 in carve_data_frag
From: netdev-bot+sashiko@kernel.org
To: geliang@kernel.org
Cc: mptcp@lists.linux.dev, kuba@kernel.org
Date: Thu, 10 Dec 2026 22:56:15 +0000
Message-ID: <179694337521.3145.198110934216981183@kernel.org>
In-Reply-To: <966dee5031d942291991532f5e4d3db2914c8a4c.1796808587.git.tanggeliang@kylinos.cn>
References: <966dee5031d942291991532f5e4d3db2914c8a4c.1796808587.git.tanggeliang@kylinos.cn>
X-sashiko-severity: Low
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 8bit
X-Mailing-List: mptcp@lists.linux.dev
List-Id: <mptcp.lists.linux.dev>
List-Post: <mailto:mptcp@lists.linux.dev>
List-Help: <mailto:mptcp+help@lists.linux.dev>
List-Subscribe: <mailto:mptcp+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:mptcp+unsubscribe@lists.linux.dev>
List-Owner: <mailto:mptcp+owner@lists.linux.dev>
Precedence: list
MIME-Version: 1.0

Thank you for your contribution! Sashiko AI review found more severe
issue(s) in other patches of this series. This mail is only an FYI, in case
you want to address the nit picks below when you respin.

Low priority / nit picks for your consideration:

- [Low] The commit author's email doesn't match the email in its only
  Signed-off-by tag.

--

mptcp: remove redundant orig_offset in carve_data_frag

This commit removes the orig_offset parameter from mptcp_carve_data_frag()
in net/mptcp/protocol.c. The function now reads pfrag->offset itself. The
only caller, mptcp_sendmsg(), is updated to match.

> Author: Geliang Tang <geliang@kernel.org>

[ ... ]

>     Signed-off-by: Geliang Tang <tanggeliang@kylinos.cn>

[Severity: Low]
The author address is geliang@kernel.org, but the only Signed-off-by uses
tanggeliang@kylinos.cn. checkpatch.pl reports this as a From/Signed-off-by
mismatch.

Could a Signed-off-by: Geliang Tang <geliang@kernel.org> line be added?
Setting the author to tanggeliang@kylinos.cn would also fix it.

Most other patches in the series have the same mismatch, including:

  mptcp: use local variable tp in sendmsg_frag
  mptcp: use local variable subflow in sendmsg_frag
  mptcp: add MSG_ZEROCOPY support

The last two patches sign off with geliang@kernel.org:

  mptcp: drop redundant wakeup after errqueue splice
  mptcp: forward ICMP errors to the msk error queue

Would it make sense to use the same addresses across the whole series?

-- 
Sashiko AI review · https://netdev-ai.bots.linux.dev/sashiko/#/patchset/cover.1796808587.git.tanggeliang%40kylinos.cn
