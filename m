Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798802252;
	b=21TDxX13ZBDJyQrgV6NccKjlcJjbNlBHMxxkY1AAYCfWTu+O0Ct4JwEm16L70KLSk9VR
	 5buveITV30dLyja8fG7GoJxoOTiTs8HkEMYWy7ooIylimSsMVEuxXXcB94OY+6OtFHXjN
	 s05swJFFTh2HCvX3He7nV6gUcjFpEw6YR532WK3Jyio6s8xRuub2K8kjeZJm4pfrkJMvI
	 P+4me1JrzGy3mbMtPTCw42yKItXfqemRBXetYOkgEF++/ZWe0ERfHL2G/Xi/6ahj897eZ
	 EaQ2DvdaEhuNwt267UbJEL8PgLEhl4otCHTnBPLmgDCKQVuFvjrcV28E1C2J1hY8LYQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798802252;
	h=Received:DKIM-Signature:Subject:From:To:Cc:Date:Message-ID:
	 In-Reply-To:References:X-sashiko-severity:Content-Type:
	 Content-Transfer-Encoding:MIME-Version;
	bh=e5QAw2fTUamSEmL4kxyeE2wXkTKUFMglFGzzoUfUz1s=;
	b=Zp9sJu80LEtBtcpV7wpz5gD3kRIseIeg7a8bCTlAkw+khnZ5kc9N3Qkgto7T9X5j+CdK
	 p8kEi+OP2WvvS/kiP5kPG/bpMI+g3/eXJbu2zJGSnRD1zckfukXj6OcVWk21Ls+kG6ZZg
	 ehut0PNiPlT0ODGwlWO9mXhmOM88stOoqaaCEusQGvX8Mu04zMr1ZYwZ5Gx+fzb958ZJ3
	 DBuezHRs7HC7smT23t1QlN5ga2n3EzioTnxeW/+rcUdoAtMl5/6Qkfx50WpIhr22Otg5R
	 6bqD6Cl0UUXaSrQOiEZdUV8qET/l9UvO8TX1Ss0SpiA5pi2LYQYle6JdJ/Ac1zigskw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Jd4cIJsW;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E47D0606A31F
	for <mptcp@lists.linux.dev>; Fri,  1 Jan 2027 11:17:31 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Jd4cIJsW
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 8FB7B1F000D4;
	Fri,  1 Jan 2027 11:17:31 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798802251;
	bh=e5QAw2fTUamSEmL4kxyeE2wXkTKUFMglFGzzoUfUz1s=;
	h=Subject:From:To:Cc:Date:In-Reply-To:References;
	b=Jd4cIJsWKjat5x+TL/PcTTso5ke6bvhLOq6F6SkmEWbu/2+GtwxHlOnizUKnO4+m9
	 U9BYsFFfDBlMvx5paaWZZZdWS2I0cFj1nTZfHxSTSOEl4sJtLwDzmmjtnAF1Z3uBGb
	 AMXWmnGPSNQ6rVCpIEy/Wy74om0kd39s/khOWoWuwo/ryYb8LIKVKRZi10hhiZkKk4
	 LyWogDQIxOEPUT3iXY5xuUN+t81aA+66wlwyTMwoV9hlYnChIDiUdh0+Snc+ZpAUMf
	 THfnzKhCvrYN93YrnSo+rb2nXoqWMltJYsjeehpCm/nZ1ZW+/c2Kh7KxuwAgmToNoC
	 VILXK5lW4B03Q==
Subject: Re: [PATCH mptcp-next mptcp-net v11 11/21] mptcp: pm: userspace: no
 cmd after a disconnect
From: netdev-bot+sashiko@kernel.org
To: matttbe@kernel.org
Cc: mptcp@lists.linux.dev, geliang@kernel.org, kuba@kernel.org
Date: Fri, 01 Jan 2027 11:17:31 +0000
Message-ID: <179880225117.3131.3778623047340084107@kernel.org>
In-Reply-To: <20261230-mptcp-pm-userspace-id0-case-v11-11-22f201fcdea3@kernel.org>
References: <20261230-mptcp-pm-userspace-id0-case-v11-11-22f201fcdea3@kernel.org>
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

Thank you for your contribution! Sashiko AI review found 2 potential
issue(s) to consider.

Critical: 0 · High: 0 · Medium: 1 (3) · Low: 1 (2)

If you believe none of the issues are legitimate, please reply to each
issue of Medium severity or higher and explain why the AI is wrong.
If any of them are legitimate and you plan to respin, please let patchwork
know by including "pw-bot: cr" as a separate line at the end of your reply
(one such reply per series is enough).

- [Medium] mptcp_userspace_pm_lock_sock() treats token equality as proof
  that the connection is unchanged, but 0 is the value shared by all…
- [Low] The changelog does not name the patches this fix depends on,
  although it carries a `Fixes: 9ab4807c84a4` tag that makes it a stable…

Pre-existing issues:
- [Medium] This problem wasn't introduced by this patch, but the negative
  tests in userspace_pm.sh cannot fail on the events they are meant to…
- [Medium] This problem wasn't introduced by this patch, but
  mptcp_pm_nl_announce_doit() returns success when…
- [Medium] This problem wasn't introduced by this patch, but
  mptcp_userspace_pm_set_flags() changes the stored backup flag before…
- [Low] This problem wasn't introduced by this patch, but the YAML spec
  does not declare the token attribute for GET_ADDR dump requests.
- [Low] This problem wasn't introduced by this patch, but
  mptcp_pm_nl_get_addr_doit() replaces the extended ACK for every error…

--

mptcp: pm: userspace: no cmd after a disconnect

This commit adds mptcp_userspace_pm_lock_sock(), which takes the msk lock and
then checks that the msk token still matches the one from the netlink request.
All the userspace PM commands now use it, so that a command is not applied to
the next connection when the socket is disconnected and reused.

> The worst case is when
> removing the ID 0: an RM_ADDR was sent, and the other peer was closing
> the initial subflow.

[ ... ]

> This is done for all the commands, including the
> ones only reading the list of addresses, not to get the ones from the
> next connection.

[ ... ]

> Fixes: 9ab4807c84a4 ("mptcp: netlink: Add MPTCP_PM_CMD_ANNOUNCE")

[Severity: Low]
This isn't a bug in this tree, but could the commit message name the patches
this fix depends on, given that the Fixes tag makes it a stable candidate?

The check in mptcp_pm_nl_remove_doit() (net/mptcp/pm_userspace.c) covers the
removal of ID 0 only because an earlier patch in this series, "mptcp: pm:
userspace: no ID0 exception for RM_ADDR", removed this path:

	if (id_val == 0) {
		err = mptcp_userspace_pm_remove_id_zero_address(msk);
		goto out;
	}

That helper was called before the lock_sock() in mptcp_pm_nl_remove_doit(),
and it took lock_sock() itself.

In a tree without that patch, converting only the lock_sock() visible in
mptcp_pm_nl_remove_doit() would leave the ID 0 removal without the token
check.

The other dependency, "mptcp: reject token 0 in mptcp_token_get_sock()", is
only mentioned below the --- line, so it is lost when the patch is applied.

Would a "Note for the backports" paragraph naming both patches help? It could
say that without the first one, the same check is needed in
mptcp_userspace_pm_remove_id_zero_address().

> diff --git a/net/mptcp/pm_userspace.c b/net/mptcp/pm_userspace.c
> index 77d2ca6bf30d7..439ea570aa77b 100644
> --- a/net/mptcp/pm_userspace.c
> +++ b/net/mptcp/pm_userspace.c
> @@ -219,6 +219,22 @@ static struct mptcp_sock *mptcp_userspace_pm_get_sock(const struct genl_info *in
>  	return msk;
>  }
>  
> +/* Only if not disconnected in the meantime: not for the next connection */
> +static bool mptcp_userspace_pm_lock_sock(struct mptcp_sock *msk,
> +					 const struct genl_info *info)
> +{
> +	struct nlattr *token = info->attrs[MPTCP_PM_ATTR_TOKEN];
> +	struct sock *sk = (struct sock *)msk;
> +
> +	lock_sock(sk);
> +	if (nla_get_u32(token) == msk->token)
> +		return true;

[Severity: Medium]
Can this comparison succeed on a disconnected msk when the request carries
MPTCP_PM_ATTR_TOKEN = 0?

The value 0 is shared by all the disconnected sockets, and it is not refused
here, in mptcp_userspace_pm_get_sock(), or in mptcp_token_get_sock() in this
tree.

mptcp_token_destroy() in net/mptcp/token.c clears the token after the unlink:

	spin_unlock_bh(&bucket->lock);
	WRITE_ONCE(msk->token, 0);

If the old token hashed to bucket 0, could this sequence happen?

CPU1                                  CPU2
mptcp_disconnect()                    mptcp_pm_nl_announce_doit(), token 0
                                        mptcp_token_get_sock()
                                          walks bucket 0, reaches this msk
  mptcp_token_destroy()
    unlinks msk from bucket 0
    msk->token = 0
                                          reads token 0, takes a reference
                                        lock_sock() waits
  mptcp_pm_data_reset()
    clears MPTCP_PM_DESTROYING
  msk lock released
                                        0 == 0, the check passes

If connect() has not been called again yet, the announce command then adds an
entry to userspace_pm_local_addr_list, adds an anno_list entry, and sets
pm.addr_signal on the closed socket.

mptcp_pm_data_reset() is only called from mptcp_disconnect() and at socket
init. Would the next connect() on this socket then inherit that state,
including the pending ADD_ADDR?

Should 0 be rejected here or in mptcp_token_get_sock()? Otherwise, does
"mptcp: reject token 0 in mptcp_token_get_sock()", mentioned in the patch
notes, need to be merged before this one?

> +
> +	release_sock(sk);
> +	NL_SET_ERR_MSG_ATTR(info->extack, token, "invalid token");

[Severity: Low]
This is a pre-existing issue, not introduced by this patch, and the v11 notes
already mention it, but is this message lost for GET_ADDR requests?

When this check fails in mptcp_userspace_pm_get_addr(), the error goes back to
mptcp_pm_nl_get_addr_doit() in net/mptcp/pm_netlink.c, which sets the extended
ACK again for any error:

	ret = mptcp_pm_get_addr(addr.addr.id, &addr, info);
	if (ret) {
		NL_SET_ERR_MSG_ATTR(info->extack, attr, "address not found");

This replaces both the message and the bad attribute, so user space sees
"address not found" pointing to the address attribute when the token was the
problem.

Could "address not found" be set only when no message is already present, or
be moved to where the address lookup fails?

[Severity: Medium]
This is a pre-existing issue in the selftests, not introduced by this patch,
but can the invalid token tests in
tools/testing/selftests/net/mptcp/userspace_pm.sh detect a command that was
wrongly accepted?

test_announce() (invalid token) and test_remove() (invalid token and invalid
ID) all look for an unexpected event without giving an event type:

	type=$(mptcp_lib_evts_get_info type "$server_evts")

mptcp_lib_evts_get_info() in mptcp_lib.sh then falls back to type 1, which is
MPTCP_EVENT_CREATED:

	mptcp_lib_get_info_value "${1}" "^type:${3:-1},"

An unexpected MPTCP_EVENT_ANNOUNCED (6) or MPTCP_EVENT_REMOVED (7) is filtered
out, the result is empty, and the test passes.

Should these calls pass $ANNOUNCED or $REMOVED explicitly, and wait for an
event that could arrive late?

> +	return false;
> +}
> +
>  int mptcp_pm_nl_announce_doit(struct sk_buff *skb, struct genl_info *info)
>  {
>  	struct mptcp_pm_addr_entry addr_val;

[ ... ]

> @@ -273,9 +293,11 @@ int mptcp_pm_nl_announce_doit(struct sk_buff *skb, struct genl_info *info)
>  	}
>  
>  	spin_unlock_bh(&msk->pm.lock);
> -	release_sock(sk);
>  
>  	err = 0;

[Severity: Medium]
This isn't a bug introduced by this patch, but should
mptcp_pm_nl_announce_doit() report success when mptcp_pm_announced_alloc()
fails?

In net/mptcp/pm.c, mptcp_pm_announced_alloc() returns false if its atomic
allocation fails:

	add_entry = kmalloc_obj(*add_entry, GFP_ATOMIC);
	if (!add_entry)
		return false;

mptcp_pm_announce_addr() and mptcp_pm_addr_send_ack() are then skipped, and
err is still set to 0.

The address stays in the local list, but no ADD_ADDR is sent and there is no
retransmit timer, while the daemon is told that the command succeeded.

Could the new release_sock label be used to return -ENOMEM in this case, after
removing the local entry if it was newly added?

> +release_sock:
> +	release_sock(sk);
> +
>   announce_err:
>  	sock_put(sk);
>  	return err;

[ ... ]

> @@ -623,7 +660,6 @@ int mptcp_userspace_pm_set_flags(struct mptcp_pm_addr_entry *local,
>  	}
>  	spin_unlock_bh(&msk->pm.lock);
>  
> -	lock_sock(sk);
>  	ret = mptcp_pm_mp_prio_send_ack(msk, &local->addr, &rem, bkup);
>  	release_sock(sk);

[Severity: Medium]
This is a pre-existing issue, not introduced by this patch, but can a failed
SET_FLAGS command leave the stored backup flag modified?

Just above, mptcp_userspace_pm_set_flags() updates the entry before knowing
whether a subflow matches:

	if (bkup)
		entry->flags |= MPTCP_PM_ADDR_FLAG_BACKUP;
	else
		entry->flags &= ~MPTCP_PM_ADDR_FLAG_BACKUP;

If the local address is in the list, but no active subflow matches both the
local and the remote addresses, mptcp_pm_mp_prio_send_ack() returns -EINVAL.
The command fails with "subflow not found", but the entry keeps the new flag.

Later GET_ADDR replies, and mptcp_pm_userspace_get_priority(), then use the
value set by the failed command:

	backup = entry && !!(entry->flags & MPTCP_PM_ADDR_FLAG_BACKUP);

Should the flag be updated only on success, or restored on error?

>  
> @@ -658,7 +694,9 @@ int mptcp_userspace_pm_dump_addr(struct sk_buff *msg,
>  
>  	sk = (struct sock *)msk;
>  
> -	lock_sock(sk);
> +	if (!mptcp_userspace_pm_lock_sock(msk, info))
> +		goto out;

[Severity: Low]
This is a pre-existing issue, not introduced by this patch, but should the
YAML spec declare the token attribute for GET_ADDR dump requests?

In Documentation/netlink/specs/mptcp_pm.yaml, get-addr lists token under the
do request, but the dump only has a reply section:

      dump:
        reply:
          attributes:
            - addr

The kernel does accept the token in a dump request. mptcp_pm_dump_addr() in
net/mptcp/pm_netlink.c uses it to select this function:

	if (info->attrs[MPTCP_PM_ATTR_TOKEN])
		return mptcp_userspace_pm_dump_addr(msg, cb);

dump_addrs() in the pm_nl_ctl.c selftest tool also sends the token with
NLM_F_DUMP.

Could token be added to the request attributes of the get-addr dump?

> +
>  	spin_lock_bh(&msk->pm.lock);
>  	mptcp_for_each_userspace_pm_addr(msk, entry) {
>  		if (is_init_id0(entry) || test_bit(entry->addr.id, bitmap->map))

[ ... ]

-- 
Sashiko AI review · https://netdev-ai.bots.linux.dev/sashiko/#/patchset/20261230-mptcp-pm-userspace-id0-case-v11-0-22f201fcdea3%40kernel.org
