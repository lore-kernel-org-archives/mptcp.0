Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796449714;
	b=oaV3Sa7IM0PlyB/0h6HbbyS/zAWPzHzZ2ncmuzN3wxmU5mZ0lu32Gh6hGTaGo7dFqgps
	 7pYcDmmxJuuOA9vI+LMcu9V1wpi2DUY4av3H0Z4vaw8jQ6V5TWLVLe9SeX94a+eFYBPNf
	 DEiUiIXOsgiWyJ1TPMeDcYxuzSi121GyL5STsDc0wi3JpfcZfjS1vBwZl9jkmh+fn3NOQ
	 64Dq5m/FZrsAru3Lkm0hvFG8+nwMN6auXq2pxzrTBvgm7BWiPwiwi7DSYwPEn54ch75X1
	 jczbOJAJ+mxzAikIgbRMlVNQS3/6NoRYPThVLuEke51M9DOq+QqzwvBx3F7PGSXRmXA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796449714;
	h=Received:DKIM-Signature:Subject:From:To:Cc:Date:Message-ID:
	 In-Reply-To:References:X-sashiko-severity:Content-Type:
	 Content-Transfer-Encoding:MIME-Version;
	bh=0j8Lx6K9D8qA9GVFuXipadoQBVf6u9fHy/jLjFG53Tw=;
	b=Bdj9E0zfTf+x404N6hmsGG6qDdDpnai0iTA+qZN2wjfnYUM1zT1FCxIZ9dGuXSB7XRAD
	 iRGuVDxqh39Fb/NJ58vnV54JwNtOBKEq0zcyqOVp0zxi0rqg/JEOahCON+zRcmSzlZdD7
	 dWVPVo8MR5T+/ahJMZ24WGGZUKdnleIgA45G5e3fQxOGw9Du2BtfwLhQfHymWT3utXXnj
	 ywVo6VNHA/4DXJrhESrdMJKgYp27nyIO6LEaW22zntfKGDtjGSqjNeShWn0UaLCPwRgbH
	 SWmWyFIC3FOwOCCACck7Klyu8ydHeHjvm/JnocvuMLtkacECae3611SKzrB3drgx2Ow==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=SbqBZY2A;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2081A606A32D;
	Sat,  5 Dec 2026 05:48:33 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=SbqBZY2A
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 20F4B1F0092B;
	Sat,  5 Dec 2026 05:48:33 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796449713;
	bh=0j8Lx6K9D8qA9GVFuXipadoQBVf6u9fHy/jLjFG53Tw=;
	h=Subject:From:To:Cc:Date:In-Reply-To:References;
	b=SbqBZY2AxDXJaOLOE22duDHHWM41SYX9bybegj7urjHD5qtR0yXh546abPJRDaO7x
	 uy9+xcn6eyvjkwAJAdB9zNqjBqNBJlNdw+oKBDWK3XevCDF6lPziiOcgz+bcLS5hlG
	 Q926RGQlzVnWtqZcetq78sMPPcTEEsc3m68XJ91hNIpIoTlfnI+0mSfCUJW+94oeee
	 FuEIF9kSsM0pPVXusSP/NawurDJ6D5rIaH1jl5hwvYyAVTgbtf1wYPvPpKXesgoT1u
	 yHb41QaSiOFsxqwLoVz1EsGBxP/HVN3aK6BmhXvokvy0iuGUjivkfYDcdYPjFTYVNP
	 MRmPJbUmCla8A==
Subject: Re: [PATCH net] mptcp: pm: preserve the port when removing ID 0
From: netdev-bot+sashiko@kernel.org
To: kyuwon.cho@skku.edu
Cc: matttbe@kernel.org, martineau@kernel.org, geliang@kernel.org,
 davem@davemloft.net, edumazet@kernel.org, kuba@kernel.org, pabeni@redhat.com,
 willemb@google.com, horms@kernel.org, kalpan.jani@mpiricsoftware.com,
 netdev@vger.kernel.org, mptcp@lists.linux.dev
Date: Sat, 05 Dec 2026 05:48:32 +0000
Message-ID: <179644971271.3146.14330962742578426620@kernel.org>
In-Reply-To: <179633974213.577499.3953204420789445318@skku.edu>
References: <179633974213.577499.3953204420789445318@skku.edu>
X-sashiko-severity: High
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

Critical: 0 · High: 1 · Medium: 0 · Low: 0

If you believe none of the issues are legitimate, please reply to each
issue of Medium severity or higher and explain why the AI is wrong.
If any of them are legitimate and you plan to respin, please let patchwork
know by including "pw-bot: cr" as a separate line at the end of your reply
(one such reply per series is enough).

- [High] The patch does not reliably fix the stale ID 0 ADD_ADDR entry
  and its WARN, and it breaks a removal form that used to work.

--

mptcp: pm: preserve the port when removing ID 0

This patch changes mptcp_nl_remove_id_zero_address() so the pending
ADD_ADDR lookup key uses the port from the removal request. Before, the
port was always forced to zero. The goal is to find and drop ID 0
announcements that were made with a port, which avoids a WARN in
mptcp_pm_announced_alloc() when the address is announced again.

> diff --git a/net/mptcp/pm_kernel.c b/net/mptcp/pm_kernel.c
> index f7396628490e3..99bc851408a45 100644
> --- a/net/mptcp/pm_kernel.c
> +++ b/net/mptcp/pm_kernel.c
> @@ -1151,7 +1151,7 @@ static int mptcp_nl_remove_id_zero_address(struct net *net,
>  		lock_sock(sk);
>  		/* Drop a possibly pending ADD_ADDR for this address. */
>  		anno_addr = msk_local;
> -		anno_addr.port = 0;
> +		anno_addr.port = addr->port;
>  		announced = mptcp_pm_announced_remove(msk, &anno_addr);

[Severity: High]
Doesn't this key still depend on how the removal request is written,
rather than on how the ID 0 entry was stored?

The ID 0 anno_list entry takes its port from the pernet endpoint behind
msk->mpc_endpoint_id. select_signal_address() copies entry->addr. Then
mptcp_pm_create_subflow_or_signal_addr() only rewrites the id to 0
before it calls mptcp_pm_announced_alloc().

mptcp_pm_announced_lookup() always compares ports:

	if (mptcp_addresses_equal(&entry->addr, addr, true))
		return entry;

The msk filter earlier in this function ignores the port when the
request has none:

	if (!mptcp_addresses_equal(&msk_local, addr, addr->port))
		goto next;

So the lookup only finds the entry if userspace repeats the endpoint's
exact port in the delete request.

Case 1: the ID 0 endpoint is "A port P signal". P has to equal
msk_local.port, as mptcp_nl_add_subflow_or_signal_addr() requires.

A portless "del id 0 A" passes the filter, builds the key {A, 0}, and
misses the {A, P} entry. The function still goes on to run:

	mptcp_pm_remove_addr(msk, &list);
	mptcp_pm_rm_subflow(msk, &list);
	__mark_subflow_endp_available(msk, 0);

The entry stays on anno_list and add_addr_signaled is not decremented.
When the next signal endpoint is added, select_signal_address() can pick
A:P again, and mptcp_pm_announced_alloc() hits:

	if (WARN_ON_ONCE(mptcp_pm_is_kernel(msk)))
		return false;

Isn't that the same splat quoted in the commit message? The commit
message says "Portless removals continue to use zero", but that looks
like the case that still fails.

Case 2: the ID 0 endpoint is a portless "A signal". It is matched to
the msk's local address A:Q by address only. After it is announced
again, the entry is stored as {A, 0}.

A "del id 0 A port Q" request passes the filter, because Q equals
msk_local.port. It now builds the key {A, Q}, which misses {A, 0}.

Before this patch the port was forced to 0 and the entry was found.
Commit 2ac7d6e62076 relied on that behaviour. Is this a regression for
that form of the request? The commit message doesn't mention the change.

There may also be a side effect when a separate, non-ID 0 endpoint A:Q
and a portless ID 0 endpoint A exist on the same msk. Could the
port-qualified request remove the anno entry of endpoint A:Q instead?
That would decrement add_addr_signaled without a matching RM_ADDR for
that id. It isn't clear whether this state can be reached.

The non-zero ID path, mptcp_nl_remove_subflow_and_signal_addr(), uses
the stored endpoint's address and port for its lookup. Would it be more
robust to do the same here? Some options:

- match the anno_list entry on entry->addr.id == 0
- use the port of the pernet endpoint for msk->mpc_endpoint_id
- match on the address only, with use_port=false

-- 
Sashiko AI review · https://netdev-ai.bots.linux.dev/sashiko/#/patchset/179633974213.577499.3953204420789445318%40skku.edu
