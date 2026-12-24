Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798089157;
	b=cOTx2jYAAtpq+Jbi0O70C5v6rFAJAYjc9gnEBhoNQiaWAGAUcx+DyNZ7toJ0IODw67Xo
	 cx/RixeRnVt8D06olC1hS5PbJ4BVfqOpR22PRuRrhbdDbqzcV20m4KZfNO2cDtoJCH09c
	 yGd906WSkMW8HJWq6F619//tpSP7dZCyrfXBflOjxhb4Nfwk8zL+EelA2jqn+G0utNOMO
	 JYDZONESI/heAJCaopzTpX8yoR7oMJcpWNjAlDLM3b78l4dK+lr1DEIxEVDHqFjmznFSp
	 QRtQVN/9iQY9hxSMFYp/ERn41TKkTahiqNVR11FheVMuggWTUxlL2f6RRNim+NCgUKA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798089157;
	h=Received:DKIM-Signature:Subject:From:To:Cc:Date:Message-ID:
	 In-Reply-To:References:X-sashiko-severity:Content-Type:
	 Content-Transfer-Encoding:MIME-Version;
	bh=tkITB57QYavtVhH0g18hskotLP953mBqrqYkzzWxGmA=;
	b=z0b1aKeUIc/jyAYFUrnb/Od1kCcMgHcSjz7OyKSk928vEr6+51KJK47yPqYFGzyfrKQN
	 gcf6ESfF3fCz7JD3+ogpO+chCfM8Ccr4rXrUtG4TUYTlkppgEri70h1fsEbDC+LaLFTrW
	 PixO+d36kx583yztBxDBCm+iTY2wnYB58RXGBX8NAgPCnpXaMmEwe2yEgc5uxgXxCQWpx
	 2qQwNQBpeWchs7g6USHWHlNowdDIRhJ5NWBm7glLM267MEFAXvp3mt925YvswjrLzh+5U
	 CDlBSJIWP0C385po5Fodf/pXIuHMYyvZ/bbJeKXqyfhoCUOW0E0aAvOG6RYLkNmrMrQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=FSIjuIIp;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id DF49E606A31A
	for <mptcp@lists.linux.dev>; Thu, 24 Dec 2026 05:12:37 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=FSIjuIIp
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 3CEC41F00ACA;
	Thu, 24 Dec 2026 05:12:37 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798089157;
	bh=tkITB57QYavtVhH0g18hskotLP953mBqrqYkzzWxGmA=;
	h=Subject:From:To:Cc:Date:In-Reply-To:References;
	b=FSIjuIIpIj6R1OygU5Zju9ZptlWSOnbBl6Kez2qXS/bBnBW9p6Fnt/p8D1FWcIuDN
	 WiUYhzqBPM0ws/JSNvOkz1/jVAcGy6OV8+Qi/Dq91nNNfxPlAqLuRg/dKFbetkkGRs
	 YHe0lKGsph/HV3Ab8JHe9lPMGLpees3nvvF2Idfu1pTU1LlGa/6zTzNz2y/cVWg6ih
	 12LM86VBmV6GJGrd+/tTgIyPvLqdZMuF/xEn1RJPwHVzlqTbm6f8SrmeTodM6Lt4Nm
	 sE5yfGrRH1aIK+cn8MBrBoQUorPr11hRC/y/j3cjUl3fzdvj/8bE+X/DCrdob/rYYN
	 Nps/eZW0pWXJQ==
Subject: Re: [PATCH mptcp-net 13/13] mptcp: pm: userspace: cap extra_subflows
 on Netlink subflow creation
From: netdev-bot+sashiko@kernel.org
To: matttbe@kernel.org
Cc: mptcp@lists.linux.dev, quanyeyang@proton.me, cuitao@kylinos.cn,
 kuba@kernel.org
Date: Thu, 24 Dec 2026 05:12:36 +0000
Message-ID: <179808915678.3131.6372026847651403311@kernel.org>
In-Reply-To: <20261222-mptcp-cmason-fixes-extract1-v1-13-1869f51c504b@kernel.org>
References: <20261222-mptcp-cmason-fixes-extract1-v1-13-1869f51c504b@kernel.org>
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

Thank you for your contribution! Sashiko AI review found 4 potential
issue(s) to consider.

Critical: 0 · High: 0 · Medium: 3 (1) · Low: 1

If you believe none of the issues are legitimate, please reply to each
issue of Medium severity or higher and explain why the AI is wrong.
If any of them are legitimate and you plan to respin, please let patchwork
know by including "pw-bot: cr" as a separate line at the end of your reply
(one such reply per series is enough).

- [Medium] The commit message names corruption of mptcpi_subflows_total,
  as reported to userspace, as one of the symptoms being fixed.
- [Medium] The new -ENOSPC branch in mptcp_pm_nl_subflow_create_doit()
  jumps to delete_addr, which removes and frees a local address entry…
- [Medium] The cleanup on the new -ENOSPC path in
  mptcp_pm_nl_subflow_create_doit() can delete the wrong local address…
- [Low] The reproduction trace in the commit message (`WARNING:
  net/mptcp/pm.c:673 at mptcp_pm_subflow_check_next`) cannot be produced…

Pre-existing issues:
- [Medium] This problem wasn't introduced by this patch, but
  mptcp_pm_data_reset() clears the PM counters, including…

--

mptcp: pm: userspace: cap extra_subflows on Netlink subflow creation

This commit makes mptcp_pm_nl_subflow_create_doit() refuse a subflow creation
with -ENOSPC once the u8 extra_subflows counter has reached U8_MAX, so that
the counter can no longer wrap back to 0. The local address entry is also
cleaned up on that new error path.

Link: https://lore.kernel.org/all/20260902-mptcp-pm-extra-subflows-v1-1-68540a866e5a@proton.me/

> This issue has been reproduced by creating 256 subflows, then by
> destroying one of them, via Netlink:
>
>   pm->extra_subflows == 0
>   WARNING: net/mptcp/pm.c:673 at mptcp_pm_subflow_check_next+0x125/0x130, CPU#2: pm_nl_ctl/728

[Severity: Low]
This isn't a bug, but can this trace still be produced on the tree this patch
applies to?

The previous patch in the series, "mptcp: pm: tolerate extra_subflows reset
on disconnect", already replaced the WARN_ON_ONCE() at this location:

net/mptcp/pm.c:mptcp_pm_subflow_check_next() {
    ...
			if (likely(pm->extra_subflows))
				pm->extra_subflows--;
			else
				pr_warn_ratelimited("extra_subflows underflow, msk=%p\n",
						    msk);
    ...
}

Without this patch, wrapping the counter on the parent tree would then only
print the rate-limited message.

Could the commit message say that the trace was taken without the previous
patch, or describe the symptom as it is after it?

> diff --git a/net/mptcp/pm_userspace.c b/net/mptcp/pm_userspace.c
> index f723a134356f3..9d179d0d2211f 100644
> --- a/net/mptcp/pm_userspace.c
> +++ b/net/mptcp/pm_userspace.c
> @@ -427,6 +427,12 @@ int mptcp_pm_nl_subflow_create_doit(struct sk_buff *skb, struct genl_info *info)
>  	local.ifindex = entry.ifindex;
>  
>  	spin_lock_bh(&msk->pm.lock);
> +	if (msk->pm.extra_subflows == U8_MAX) {

[Severity: Medium]
Can mptcpi_subflows_total still be reported as 0 with this cap?

The commit message lists the corruption of mptcpi_subflows_total as one of
the symptoms being fixed. The check in mptcp_pm_nl_subflow_create_doit() only
refuses a creation once extra_subflows is already U8_MAX, so the counter can
legitimately stay at 255.

The initial subflow is then added on top of it:

net/mptcp/sockopt.c:mptcp_diag_fill_info() {
    ...
	info->mptcpi_subflows_total = info->mptcpi_extra_subflows +
		__mptcp_has_initial_subflow(msk);
    ...
}

mptcpi_subflows_total is a __u8 in struct mptcp_info. With 255 extra subflows
and an established initial subflow, the sum is 256, and userspace reads 0.

The MP_JOIN check in net/mptcp/pm.c:mptcp_pm_allow_new_subflow() allows the
same state:

	ret = pm->extra_subflows < U8_MAX;

Would it make sense to cap both paths at U8_MAX - 1, or to saturate the sum
in mptcp_diag_fill_info()?

> +		spin_unlock_bh(&msk->pm.lock);
> +		GENL_SET_ERR_MSG(info, "too many extra subflows");
> +		err = -ENOSPC;
> +		goto delete_addr;

[Severity: Medium]
Can this goto free a local address entry that this request did not create?

mptcp_userspace_pm_append_new_local_addr() returns success without allocating
anything when both the address and the ID match an existing entry:

net/mptcp/pm_userspace.c:mptcp_userspace_pm_append_new_local_addr() {
    ...
	} else if (addr_match && id_match) {
		ret = entry->addr.id;
	}
    ...
}

The caller cannot tell this case apart from a new allocation. If a create
request reuses an existing address and ID while extra_subflows is U8_MAX, the
new branch jumps to delete_addr, and mptcp_userspace_pm_delete_local_addr()
unlinks and frees the existing entry. That entry may still be used by live
subflows, or may have been announced to the peer.

After that:

- mptcp_pm_nl_remove_doit() for that ID fails with "address with id %u not
  found", so RM_ADDR can no longer be sent for it

- the ID can be assigned to another address while old subflows still use it

- the backup flag read by mptcp_pm_userspace_get_priority() is lost

- local_addr_used is under-reported

The commit message defers the unconditional delete as a pre-existing issue,
but this branch adds a new, deterministic way to reach it.

The limit check doesn't depend on the address entry. Could the counter slot
be reserved before the append, and released if the append fails, so that there
is nothing to undo on refusal?

> +	}
>  	msk->pm.extra_subflows++;

[Severity: Medium]
This is a pre-existing issue, not introduced by this patch, but can this
increment race with the reset done in mptcp_disconnect()?

mptcp_pm_nl_subflow_create_doit() updates extra_subflows under pm.lock only,
before taking the msk socket lock. mptcp_disconnect() calls
net/mptcp/pm.c:mptcp_pm_data_reset(), which clears the counters without
holding pm.lock:

	memset(&pm->reset, 0, sizeof(pm->reset));

The two paths share no lock for this field, so this looks possible:

CPU0                                    CPU1
mptcp_pm_nl_subflow_create_doit()       mptcp_disconnect()
  spin_lock_bh(&msk->pm.lock)
  load extra_subflows == N
                                          mptcp_pm_data_reset()
                                            memset(&pm->reset, 0, ...)
  store extra_subflows = N + 1

The reset is then lost, and the reused socket keeps a stale count that is too
high. With the new cap, such a stale value can cause -ENOSPC to be returned
too early.

Would taking pm.lock around the reset close this window?

>  	spin_unlock_bh(&msk->pm.lock);
>  
> @@ -437,6 +443,7 @@ int mptcp_pm_nl_subflow_create_doit(struct sk_buff *skb, struct genl_info *info)
>  	if (err) {
>  		GENL_SET_ERR_MSG_FMT(info, "connect error: %d", err);
>  
> +delete_addr:
>  		spin_lock_bh(&msk->pm.lock);
>  		mptcp_userspace_pm_delete_local_addr(msk, &entry);

[Severity: Medium]
When reached from the new -ENOSPC branch, is this guaranteed to delete the
entry that was just appended?

mptcp_userspace_pm_append_new_local_addr() compares addresses including the
port, and adds new entries at the tail of the list:

	addr_match = mptcp_addresses_equal(&e->addr, &entry->addr, true);

mptcp_userspace_pm_delete_local_addr() uses mptcp_userspace_pm_lookup_addr(),
which ignores both the port and the ID, and returns the first match:

	if (mptcp_addresses_equal(&entry->addr, addr, false))
		return entry;

For example, with extra_subflows at U8_MAX:

- the list already holds A:p1 with ID 1

- a create request for A:p2 with ID 2 appends a new entry at the tail

- the request is refused, and the lookup finds A:p1 first

The older A:p1 entry with ID 1 is then freed, while the A:p2 entry from the
refused request stays registered and keeps ID 2 in use.

The lookup mismatch already existed on the connect failure path, but the
commit message says that the local address entry is cleaned up in the new case
as well.

Tracking whether an entry was created would not be enough here. Could the
rollback target that exact entry, or could the limit be checked before the
append?

>  		spin_unlock_bh(&msk->pm.lock);

-- 
Sashiko AI review · https://netdev-ai.bots.linux.dev/sashiko/#/patchset/20261222-mptcp-cmason-fixes-extract1-v1-0-1869f51c504b%40kernel.org
