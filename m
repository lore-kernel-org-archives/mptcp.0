Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796156051;
	b=Q/Y9hWyCVGu7Bh6dmmXqBDUT8dwPbtDuNZHF0AFjMG8TrMBa+Bjkc4iFZGpBK8Hvyt2t
	 c/kXZnntE3Rsb1UrKgTlLGV40t6B8+XCCgc4PiwXRgn7vfpPVcvVHssgZqnlM0ZxyPLA1
	 O6k3dqtEAFYhmVp72JUcTEcstd4MWDv0WophHIvc+2M/yL6aa+5A+LP5AfM8s6CTkCazr
	 nyv0UPsRNebsLnmQM9NtIn+mIBz7jDTjWTdlXkmvUhK393A7F6GfkVtNG14uAcVdvx7Ln
	 2n2rrQvhJrkaGmb9QnM3bepZhfbdefSIa7+E8quNoX2kFvOSE8tp5+dUKyJimyr3lAA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796156051;
	h=Received:DKIM-Signature:Subject:From:To:Cc:Date:Message-ID:
	 In-Reply-To:References:X-sashiko-severity:Content-Type:
	 Content-Transfer-Encoding:MIME-Version;
	bh=TGeztfVh+mwCLYE5uUS57ybJJJiGWiRDA0qu3ESXREo=;
	b=QQ8ro0Jgm7ijMrXRFPC2gP2rn6/kueHDqKvNKf+T7AiSvlnULQ5EWH/JkZuJ0NpcbeEs
	 YkDodr69ZQ9dVH8pOCaeu9aFuM7NTAFKPfzpan3s+GvNO7OaNq9BoDYqnvMIPvF0fKY3Z
	 8QDgx5hSiLK73kUs9FwWqpo9chgNAPuaYDFDw0uW5pA+7GBAl+D9/PqjjOH8+kW9yyOnX
	 mgXlB9q6+ijeC7CBAKisJyH6fjkApndZPcKogksp8SSbtwyNtO1Q9EH0uiZfIiQkHSk3j
	 KxB2ug7CRD1HsdmV7JWi71ZaKukNxc/ilYbwBuySO04+fNyRSYqTQkb6ugBYVpNRa1Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=XmP6ZL+1;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 76ADD60A260F
	for <mptcp@lists.linux.dev>; Tue,  1 Dec 2026 20:14:11 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=XmP6ZL+1
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 9D9F21F031E6;
	Tue,  1 Dec 2026 20:14:10 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796156050;
	bh=TGeztfVh+mwCLYE5uUS57ybJJJiGWiRDA0qu3ESXREo=;
	h=Subject:From:To:Cc:Date:In-Reply-To:References;
	b=XmP6ZL+1RDSVOvI9HVCuGvk99K984aggenIuLNnpTjvPLXKtos3tAkdzLI7O13DBd
	 CnpvTaMg27QvBXn04tLMBe7UZqaUjvK/VMj8O+M8/EGVyV4neTNJtX193ID1t/slBv
	 TfLhAstb6ld+XJozFrBMs0kJWrzw3uDWYnOPiV6ZBLjVDDbP+C1XHqJyRN4l0+VePu
	 tCdq86Isus7cclzt8p3tohhq+9dwyyu3ZJzWBFgW8+jmZZ6/BW0Q8CHDUQqUPLwceh
	 wZaLFH0C3xfhpstpK4Kz7HkHU06ZkKJVIPR1tCRrXWCxXhekWwkg3ubWTzs51pC4G+
	 /X/zQOGhfODdg==
Subject:
 Re: [PATCH mptcp-next v12 5/7] Documentation: msg_zerocopy: add MPTCP support
From: netdev-bot+sashiko@kernel.org
To: geliang@kernel.org
Cc: mptcp@lists.linux.dev, tanggeliang@kylinos.cn, kuba@kernel.org
Date: Tue, 01 Dec 2026 20:14:10 +0000
Message-ID: <179615605013.3143.13305468934241297477@kernel.org>
In-Reply-To: <9211b5530d9dcedf2307274f01d56b21eb98e2fd.1796019473.git.tanggeliang@kylinos.cn>
References: <9211b5530d9dcedf2307274f01d56b21eb98e2fd.1796019473.git.tanggeliang@kylinos.cn>
X-sashiko-severity: Medium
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

Thank you for your contribution! Sashiko AI review found 1 potential
issue(s) to consider.

Critical: 0 · High: 0 · Medium: 1 · Low: 0

If you believe none of the issues are legitimate, please reply to each
issue of Medium severity or higher and explain why the AI is wrong.
If any of them are legitimate and you plan to respin, please let patchwork
know by including "pw-bot: cr" as a separate line at the end of your reply
(one such reply per series is enough).

- [Medium] This patch adds MPTCP to the MSG_ZEROCOPY documentation
  alongside TCP.

--

Documentation: msg_zerocopy: add MPTCP support

This commit updates Documentation/networking/msg_zerocopy.rst to list
MPTCP as a protocol that supports MSG_ZEROCOPY, alongside TCP, UDP and
VSOCK. It also mentions MPTCP in the notification error queue and
Loopback sections.

> diff --git a/Documentation/networking/msg_zerocopy.rst b/Documentation/networking/msg_zerocopy.rst
> index 78fb70e748b77..a06055f1243ad 100644
> --- a/Documentation/networking/msg_zerocopy.rst
> +++ b/Documentation/networking/msg_zerocopy.rst
> @@ -7,8 +7,8 @@ Intro
>  =====
>  
>  The MSG_ZEROCOPY flag enables copy avoidance for socket send calls.
> -The feature is currently implemented for TCP, UDP and VSOCK (with
> -virtio transport) sockets.
> +The feature is currently implemented for TCP, MPTCP, UDP and VSOCK
> +(with virtio transport) sockets.

[Severity: Medium]

With MPTCP listed here, the "Deferred copies" section of this file now
covers MPTCP too:

  reason, the kernel signals if data was completed with a copy, by
  setting flag SO_EE_CODE_ZEROCOPY_COPIED in field ee_code on return.

Does MPTCP report SO_EE_CODE_ZEROCOPY_COPIED when a subflow route lacks
NETIF_F_SG?

In mptcp_sendmsg_frag() in net/mptcp/protocol.c, the ubuf is attached
whether or not the route has SG. The NETIF_F_SG check only decides
whether SKBFL_PURE_ZEROCOPY is set:

	if (dfrag->ubuf && !skb_zcopy(skb)) {
		skb_zcopy_set(skb, dfrag->ubuf, NULL);
		if (ssk->sk_route_caps & NETIF_F_SG) {
			skb_shinfo(skb)->flags |= SKBFL_PURE_ZEROCOPY;
			zc = true;
		}
	}

mptcp_sendmsg() clears uarg_to_msgzc(ubuf)->zerocopy in only three
cases:

  - PAGE_SIZE > U16_MAX + 1
  - MSG_FASTOPEN or DEFER_CONNECT
  - -EFAULT on the first chunk

By contrast, tcp_sendmsg_locked() in net/ipv4/tcp.c handles the non-SG
case directly:

	if (sk->sk_route_caps & NETIF_F_SG)
		zc = MSG_ZEROCOPY;
	else
		uarg_to_msgzc(uarg)->zerocopy = 0;

On a non-SG MPTCP subflow, the user pages are copied later in the
stack. Examples are __skb_linearize() called from validate_xmit_skb(),
or ESP's skb_cow_data().

msg_zerocopy_alloc() always sets SKBFL_DONT_ORPHAN. Because of that,
skb_orphan_frags() returns 0 and skb_copy_ubufs() never runs, so
uarg->zerocopy stays 1. __msg_zerocopy_callback() then sends the
completion without the flag:

	if (!is_zerocopy)
		serr->ee.ee_code |= SO_EE_CODE_ZEROCOPY_COPIED;

Would MPTCP applications then never get the documented signal to stop
using MSG_ZEROCOPY? This could happen with IPsec without hardware
offload, with sk_gso_disabled set, or on a device without SG. It would
also happen when only some subflows of a connection lack SG.

Should the MPTCP code clear ->zerocopy for non-SG subflows, as TCP
does, before this document lists MPTCP alongside TCP?

[ ... ]

-- 
Sashiko AI review · https://netdev-ai.bots.linux.dev/sashiko/#/patchset/cover.1796019473.git.tanggeliang%40kylinos.cn
