Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798249030;
	b=0V7eUEkbg+lBt4WJhr2oyqX/qQHaXgOW2OGe2VOMydCGwButoSkugv+CrrvwjQAvOtEf
	 WnreoP6ojBM8uLzwgTLpS2OxVSCMizVUJgndyQm/EP0FXrG80HLS4EkV1h0LaxI5u50pp
	 3P9LH2C9D6Im2QkuuXTMWWOh2vgG8AACnBG3+EDpjnIGvDYKcNWg/uG/+RPYV4UfX2dEh
	 akoocSFaBwxRSMMKlo36aIVufOWts4QERGLFF0lxbGb59fo1heUofufw2bi7IEhNXudSM
	 GXU/MvvSBTtzZIg4QOsQGzjgVklY+hsZidr6stzqjGiF0fV0Jukna3TARbHsDJ6cqrQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798249030;
	h=Received:DKIM-Signature:Subject:From:To:Cc:Date:Message-ID:
	 In-Reply-To:References:X-sashiko-severity:Content-Type:
	 Content-Transfer-Encoding:MIME-Version;
	bh=gWKjzAeVB3WSpiBpClZbH/+O9qSzbZX8FSDTrKTbvQw=;
	b=FehNGoxx/iGm+8p5aER9bQTJtqlmACVRi6yuvrOpfcgz90ofr30KGwvOfF11T0moRRlT
	 U4dpx9blJJSv4eK28Expn+jV5nzio49gVHo6/wQTs132+AdvwwiDbEO1ZPZbY0cW0YJKh
	 YB13psUAtL2p5zylnz1kOvZsRwUzjSz0s9xJRV4bOtRQuefFyEFSBUFmPws0c86/cWafL
	 gV8AZOpi2roPA+0GzZ1ASLkQWgPfqwqmU2OVTIe9ttQc+OycHifJZ2FIH1IcuyC7Bi1+H
	 iIhO/UiyLNR+mtj0yHTFo+6OJDOHFZ95w24JZ3okJLeNCefiEJCjl5N76sSbyP2+kiQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=PjLfpPr7;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id F00FE606A31A
	for <mptcp@lists.linux.dev>; Sat, 26 Dec 2026 01:37:09 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=PjLfpPr7
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 9AB5B1F000D9;
	Sat, 26 Dec 2026 01:37:09 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798249029;
	bh=gWKjzAeVB3WSpiBpClZbH/+O9qSzbZX8FSDTrKTbvQw=;
	h=Subject:From:To:Cc:Date:In-Reply-To:References;
	b=PjLfpPr7blVSnEbnumKGwI6uCxICQdNCI09DWpvQTNXvf1cj0RagPBDD8dZYXPpi7
	 dFJuz+A/PPYUby+29bArS58dm0fCibYpF6ZAErpybRZHe/WOBag1b5umDYFS3fZV2M
	 Ru8jQWZpQppWOvsTqblyJC1sILMepWEgHeecs3IUEoCCCvC+9zFRg3XknvsmAF2+P3
	 ju6gpAYEOOQhHRp4RmhhEAQk0BSqOJvH2KGhrbygV3EbrAB7OMxRKfnSnykAyvU2Im
	 KWIYapFxOVsIPACxZvKGL8Qi73r2DOdXGx4zMCn1NL0G5fxVrZiL9YqJeg6aVRFKRd
	 tOq+pBJND/zNg==
Subject: Re: [PATCH mptcp-next mptcp-net v9 13/19] mptcp: pm: userspace: keep
 known addr on connect error
From: netdev-bot+sashiko@kernel.org
To: matttbe@kernel.org
Cc: mptcp@lists.linux.dev, geliang@kernel.org, kuba@kernel.org
Date: Sat, 26 Dec 2026 01:37:09 +0000
Message-ID: <179824902919.3131.5789335395670476167@kernel.org>
In-Reply-To: <20261224-mptcp-pm-userspace-id0-case-v9-13-b2d3d2611e5b@kernel.org>
References: <20261224-mptcp-pm-userspace-id0-case-v9-13-b2d3d2611e5b@kernel.org>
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

Critical: 0 · High: 0 · Medium: 1 (2) · Low: 0

If you believe none of the issues are legitimate, please reply to each
issue of Medium severity or higher and explain why the AI is wrong.
If any of them are legitimate and you plan to respin, please let patchwork
know by including "pw-bot: cr" as a separate line at the end of your reply
(one such reply per series is enough).

- [Medium] At this commit, the new `if (is_new)` cleanup in
  mptcp_pm_nl_subflow_create_doit() (net/mptcp/pm_userspace.c) has no…

Pre-existing issues:
- [Medium] This problem wasn't introduced by this patch, but a failed
  subflow creation from the any address (0.0.0.0 or ::) can leave an…
- [Medium] This problem wasn't introduced by this patch, but
  mptcp_pm_nl_subflow_create_doit() (net/mptcp/pm_userspace.c) can still…

--

mptcp: pm: userspace: keep known addr on connect error

When a subflow requested by the userspace daemon cannot be created, the
entry linked to its local address was always removed from the local address
list, even if it was already there before. This patch reports whether the
entry has been added for the new subflow, and only removes it on error in
that case.

> diff --git a/net/mptcp/pm_userspace.c b/net/mptcp/pm_userspace.c
> index 93a3b017e7626..b54593d0f1935 100644
> --- a/net/mptcp/pm_userspace.c
> +++ b/net/mptcp/pm_userspace.c

[ ... ]

> @@ -183,7 +185,7 @@ static int mptcp_pm_userspace_get_local_id(struct mptcp_sock *msk,
>  	/* Same ID for all the subflows using this address */
>  	skc->addr.port = 0;
>  
> -	return mptcp_userspace_pm_append_new_local_addr(msk, skc, true);
> +	return mptcp_userspace_pm_append_new_local_addr(msk, skc, true, NULL);

[Severity: Medium]
This isn't a bug introduced by this patch, but can the entry added here by
mptcp_pm_userspace_get_local_id() be left behind when creating a subflow
from the any address (0.0.0.0 or ::) fails?

With a wildcard address and a non-zero ID, __mptcp_subflow_connect() in
net/mptcp/subflow.c sets local_id to -1, and the ID is resolved after the
routing:

tcp_connect()
  icsk_af_ops->rebuild_header()
    subflow_chk_local_id()
      mptcp_pm_get_local_id()
        mptcp_pm_userspace_get_local_id()
          mptcp_userspace_pm_append_new_local_addr(msk, skc, true, NULL)

If the source address picked by the route is neither in the list nor the
initial one, a second entry is added for it. tcp_connect() can still fail
after that, e.g. in memory pressure:

	buff = tcp_stream_alloc_skb(sk, sk->sk_allocation, true);
	if (unlikely(!buff))
		return -ENOBUFS;

The error path in mptcp_pm_nl_subflow_create_doit() then only looks up the
wildcard address. The implicit entry stays in userspace_pm_local_addr_list
and keeps its ID, while no subflow has been created.

The notes below the '---' line list this case as not handled, and not new.
Could the implicit entry be removed as well in this error path?

>  }

[ ... ]

> @@ -445,7 +449,8 @@ int mptcp_pm_nl_subflow_create_doit(struct sk_buff *skb, struct genl_info *info)
>  		goto create_err;
>  	}
>  
> -	err = mptcp_userspace_pm_append_new_local_addr(msk, &entry, false);
> +	err = mptcp_userspace_pm_append_new_local_addr(msk, &entry, false,
> +						       &is_new);
>  	if (err < 0) {
>  		NL_SET_ERR_MSG_ATTR(info->extack, laddr,
>  				    "did not match address and id");
> @@ -460,9 +465,11 @@ int mptcp_pm_nl_subflow_create_doit(struct sk_buff *skb, struct genl_info *info)
>  	if (err) {
>  		GENL_SET_ERR_MSG_FMT(info, "connect error: %d", err);
>  
> -		spin_lock_bh(&msk->pm.lock);
> -		mptcp_userspace_pm_delete_local_addr(msk, &entry);
> -		spin_unlock_bh(&msk->pm.lock);
> +		if (is_new) {
> +			spin_lock_bh(&msk->pm.lock);

[Severity: Medium]
This is a pre-existing issue, but can the entry already be in use by another
subflow when mptcp_pm_nl_subflow_create_doit() in net/mptcp/pm_userspace.c
reaches this point?

is_new is set under msk->pm.lock when the entry is appended, but this lock
is then released during __mptcp_subflow_connect(). The MP_JOIN path only
takes msk->pm.lock, so the msk socket lock held here does not exclude it:

netlink handler                       softirq, MP_JOIN SYN received
append entry for address B, ID X
  is_new = true
__mptcp_subflow_connect()
                                      subflow_token_join_request()
                                        mptcp_pm_get_local_id() returns X
                                        subflow_req->local_id = X
                                      mptcp_synack_options()
                                        opts->join_id = X
  kernel_connect() fails
is_new is true: entry X is deleted

If the join completes, the incoming subflow has a local ID that is no longer
in the list. MPTCP_PM_CMD_REMOVE for this ID then returns -EINVAL, and the
ID can be given to another address.

The notes below the '---' line list this case as not handled, and not new.
Would it make sense to check that no other subflow or join request uses this
ID before deleting the entry?

> +			mptcp_userspace_pm_delete_local_addr(msk, &entry);

[Severity: Medium]
Does this call remove anything when the new entry has the ID 0?

mptcp_pm_nl_subflow_create_doit() sets the port to 0 for the ID 0, so the
entry added there always matches is_init_id0(). At this commit,
mptcp_userspace_pm_delete_local_addr() in net/mptcp/pm_userspace.c returns
before unlinking such an entry:

	/* Linked to the initial subflow: only removed with RM_ADDR */
	if (is_init_id0(entry))
		return 0;

The entry added for the failed subflow then stays in
userspace_pm_local_addr_list, and the ID 0 can be linked to an address that
no subflow uses. This looks possible in two cases:

- The ID 0 has been removed with MPTCP_PM_CMD_REMOVE, then a new subflow is
  requested with the ID 0, and the connect fails.

- The request is sent before the connection is fully established: the entry
  is added first, then __mptcp_subflow_connect() returns -ENOTCONN.

In the second case, mptcp_pm_userspace_add_id0() can later fail on the ID
match if the leftover entry has another address. This error is ignored, so
the real initial address is not recorded:

	/* Errors are fine: already added by the daemon, or no memory */
	mptcp_userspace_pm_append_new_local_addr(msk, &entry, false, NULL);

The notes below the '---' line mention that an ID0 entry added after a
RM_ADDR is still kept until a following patch. Both cases appear to be fixed
later in the series by "mptcp: pm: userspace: keep addr on subflow destroy".

Could the ID 0 handling be done in this patch, or before it, so that the
cleanup also works for the ID 0 at this point in the series?

> +			spin_unlock_bh(&msk->pm.lock);
> +		}
>  	}
>  
>  release_sock:

[ ... ]

-- 
Sashiko AI review · https://netdev-ai.bots.linux.dev/sashiko/#/patchset/20261224-mptcp-pm-userspace-id0-case-v9-0-b2d3d2611e5b%40kernel.org
