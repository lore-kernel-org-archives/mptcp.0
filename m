Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798104674;
	b=inrnOFR6a1cDxU34KhbLSBgvem5gbUk05Ot4p3ttBwuumlNFyY8TkjjmKfJomvTUh76U
	 t8l+9F9e/Hb5/3ULpCaABkoj+XSjbc/YkifwM2XbOusNAFxypdAeGeww4KVV07i2X9tYc
	 rRy7KbmqyqBLyeHG05EwDypLkzTcdpXai7Oje6n/W4SuOreOi87FLW8ducEt+t5S8x3Yn
	 +vGg0xfiPFbqFHwpF2lkRrHDG6q9fD+s4hhbeceUxMzma6B2mI6qQRdF7nNO6NHg9Udo4
	 FN560/YM6nM1rQpzgswX3PQO9udGQSh4PDrW7L4ZiksXFpSeoROSrpdiKqYoOpTPEYA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798104674;
	h=Received:DKIM-Signature:Subject:From:To:Cc:Date:Message-ID:
	 In-Reply-To:References:X-sashiko-severity:Content-Type:
	 Content-Transfer-Encoding:MIME-Version;
	bh=7QJ1YNFfN838GDNpl6mFRzrP8RhcVTxAp6bhgHBZTOc=;
	b=TgX54DG+vSeNPhnFF5X8Poty3UZMhXYVDmZbkh2I+zvJZx1FV4aHJrAvSk8oCs/oE1pp
	 r8VK7HyA1yXad5NWBmgVKF4c7jGBXtbzFUG0EDfZnNk8K7P9CIJMvabAmyBsFH6r9x1t7
	 u6n9d/u2OgR32zmVPM9llU/leJvU+bNu0bu/pZpS39TQhgox5zU8A4M/8728qvbUYBuGm
	 voNX2Jivcqj783N/j/9BjIesck1/38gZ0wVARKBxfoKVRKKpPJAu96fVFaN1Bg+N45Fld
	 uAnoWmt72p8+g0J1fOcahGKjBgcJWVDIn5GWppcHNg+Ifwvm5jAxXEdm8KqK2uxXggA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=S2pAo8sg;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id EBE24606A31A
	for <mptcp@lists.linux.dev>; Thu, 24 Dec 2026 09:31:13 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=S2pAo8sg
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 795521F000E4;
	Thu, 24 Dec 2026 09:31:13 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798104673;
	bh=7QJ1YNFfN838GDNpl6mFRzrP8RhcVTxAp6bhgHBZTOc=;
	h=Subject:From:To:Cc:Date:In-Reply-To:References;
	b=S2pAo8sgdxGc3BOdbaNQQ+zKvzRZ9RiIcKVJFkVlhwStiQ2EEyHH27Lb89pxwTN97
	 Ay3UpVep+ryE312mX5XWKdybn96Lo1WEuSjQooaPvEGuwnnGkxomvtRWQ6PFxb3ACh
	 8emlKdAM7rkSTQUdKUPzK8YgKLCnHC4HsOlwyCrLyjDTZHtNysOvbhwMavyqSiccFv
	 HblDxrl5DauUk/HAbsApROQAFh3KtxxLM7TuW6FSFnuqtFjF+3dIYhV85k7EqCzRxQ
	 eEH8B+p/pvmuFPU2leJJZB8SlAtw4prTIZfVSFLnbPMT3nySVFsZxahl8ubPqnYVth
	 N86iP970rfhxg==
Subject: Re: [PATCH mptcp-net v8 07/16] mptcp: pm: userspace: allow announcing
 ID0 addr
From: netdev-bot+sashiko@kernel.org
To: matttbe@kernel.org
Cc: mptcp@lists.linux.dev, geliang@kernel.org, kuba@kernel.org
Date: Thu, 24 Dec 2026 09:31:13 +0000
Message-ID: <179810467305.3131.7425102231073251875@kernel.org>
In-Reply-To: <20261222-mptcp-pm-userspace-id0-case-v8-7-4fe2ae8655ec@kernel.org>
References: <20261222-mptcp-pm-userspace-id0-case-v8-7-4fe2ae8655ec@kernel.org>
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

- [Low] When no ID0 entry is in the local list,
  mptcp_pm_nl_announce_doit() can now send an ADD_ADDR with ID 0 for an…

Pre-existing issues:
- [Medium] This problem wasn't introduced by this patch, but at this
  commit the userspace PM counters are not symmetric.
- [Medium] This problem wasn't introduced by this patch, but
  mptcp_pm_nl_announce_doit() returns success even when the ADD_ADDR was…
- [Low] This problem wasn't introduced by this patch, but announce_addr()
  in the pm_nl_ctl selftest helper stores the ID in a u_int32_t and…

--

mptcp: pm: userspace: allow announcing ID0 addr

This commit lets the userspace PM announce an address with ID 0, which was
previously always refused by mptcp_pm_nl_announce_doit(). The ID attribute
has to be explicitly set, and the address must not have a specific port.

Link: https://datatracker.ietf.org/doc/html/rfc8684#section-3.4.1-13 [1]

> diff --git a/net/mptcp/pm_userspace.c b/net/mptcp/pm_userspace.c
> index b2f36daf16166..073d59d822636 100644
> --- a/net/mptcp/pm_userspace.c
> +++ b/net/mptcp/pm_userspace.c
> @@ -241,7 +241,10 @@ int mptcp_pm_nl_announce_doit(struct sk_buff *skb, struct genl_info *info)
>  	if (err < 0)
>  		goto announce_err;
>  
> -	if (addr_val.addr.id == 0) {
> +	/* The ID0 has to be explicitly set, and its entry has no port */
> +	if (addr_val.addr.id == 0 &&
> +	    (addr_val.addr.port ||
> +	     !nla_find_nested(addr, MPTCP_PM_ADDR_ATTR_ID))) {

[Severity: Low]
When there is no ID0 entry in the local address list, can this check in
mptcp_pm_nl_announce_doit() now let an ADD_ADDR with ID 0 be sent for an
address other than the initial one?

The commit message says the ID0 entry "could be replaced by another IP
address" and leaves that choice to the userspace daemon. However, a Linux
peer using the in-kernel PM only echoes such an ADD_ADDR, and does not
create a subflow from it:

net/mptcp/pm.c:mptcp_pm_add_addr_received() {
	...
	/* - id0 should not have a different address
	...
	} else if ((addr->id == 0 && !mptcp_pm_is_init_remote_addr(msk, addr)) ||
	...
		mptcp_pm_announce_addr(msk, addr, true);
		mptcp_pm_add_addr_send_ack(msk);
	...
}

On the sending side, the in-kernel PM only uses ID 0 for the endpoint
matching the initial address, in mptcp_pm_create_subflow_or_signal_addr():

	if (endp_id == msk->mpc_endpoint_id && local.addr.port == 0)
		local.addr.id = 0;

Is it intended that the daemon gets a success here, while the announcement
has no effect with such a peer?

[Severity: Low]
This isn't a bug introduced by this patch, but can the pm_nl_ctl selftest
helper send an unintended ID 0 on big-endian systems?

tools/testing/selftests/net/mptcp/pm_nl_ctl.c:announce_addr() {
	...
	u_int32_t id = UINT_MAX;
	...
			id = atoi(argv[arg]);
	...
			rta->rta_type = MPTCP_PM_ADDR_ATTR_ID;
			rta->rta_len = RTA_LENGTH(1);
			memcpy(RTA_DATA(rta), &id, 1);
	...
}

The memcpy() takes the first byte of a 32-bit integer. On big-endian, this is
the most significant byte, so IDs 1 to 255 are sent as 0.

Such a request was rejected before with "invalid addr id". With the new
check, and without a port, it is handled as an explicit ID0.

Could a u_int8_t variable be used for the attribute value there?

>  		NL_SET_ERR_MSG_ATTR(info->extack, addr, "invalid addr id");
>  		err = -EINVAL;
>  		goto announce_err;

[Severity: Medium]
This is a pre-existing issue, but are the userspace PM counters asymmetric at
this commit?

Further down in mptcp_pm_nl_announce_doit(), add_addr_signaled is incremented
each time mptcp_pm_announced_alloc() returns true:

	if (mptcp_pm_announced_alloc(msk, &addr_val.addr)) {
		msk->pm.add_addr_signaled++;

With the userspace PM, mptcp_pm_announced_alloc() also returns true when the
address is already known, after having only reset the timer.

If the same address is announced twice and then removed,
mptcp_userspace_pm_remove_addr_entry() decrements the counter only once:

	if (mptcp_pm_announced_remove(msk, &entry->addr))
		anno_nr++;
	...
	msk->pm.add_addr_signaled -= anno_nr;

Similarly, mptcp_pm_nl_remove_doit() unlinks and frees an entry that was
counted in local_addr_used, without decrementing that counter:

	list_del_rcu(&match->list);
	spin_unlock_bh(&msk->pm.lock);

Both values are then exposed via mptcp_info.

This looks to be addressed later in the series by "mptcp: pm: count
re-announced addr only once" and "mptcp: pm: userspace: decrement
local_addr_used when remove".

[Severity: Medium]
This is a pre-existing issue, but can mptcp_pm_nl_announce_doit() report a
success when the ADD_ADDR has not been queued?

	if (mptcp_pm_announced_alloc(msk, &addr_val.addr)) {
		msk->pm.add_addr_signaled++;
		mptcp_pm_announce_addr(msk, &addr_val.addr, false);
		mptcp_pm_addr_send_ack(msk);
	}
	...
	err = 0;

mptcp_pm_announced_alloc() returns false if the GFP_ATOMIC allocation fails,
or if MPTCP_PM_DESTROYING is set. There is no else branch for that, and no
retransmit timer has been started.

mptcp_pm_announce_addr() returns -EINVAL if another ADD_ADDR is still
pending, and this value is ignored. The retransmit timer normally recovers
from this second case, but not when add_addr_timeout is set to 0.

In these cases, the local entry just added by
mptcp_userspace_pm_append_new_local_addr() is not rolled back either.

Should these errors be returned to the userspace daemon?

-- 
Sashiko AI review · https://netdev-ai.bots.linux.dev/sashiko/#/patchset/20261222-mptcp-pm-userspace-id0-case-v8-0-4fe2ae8655ec%40kernel.org
