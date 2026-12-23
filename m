Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797998921;
	b=zif3qwHvkB9Y/34ei7AdCgNhMZIuuqI+jadeYV0dsLw8e+1JsvKaGd/m9/T8iNfN+O7E
	 qwyUAbfmmdXbAGz6BqawTjVdKZIAGyDVhLMgFnMectAvMpF5EZEFmQMak1ju/9cgm/D8N
	 jFMY2g0A8DMSA9wMt+WTFtNqnXZnKum8Wy5M00M6JuzY69ufACIItqZsNWjBK982zPnUu
	 cAf3TjsjBG5ZMoJf0MxgfvwefgBB2RWtZUMBhifq6xvyhmjULRSqwUyJyzXr3xjBviwWY
	 0AeDalmf1X+qN2QcvWjLbl50ZGRPmeczps4L2yvKhhJNPdaMlQQnyfXvIWGsoAeJzzA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797998921;
	h=Received:DKIM-Signature:Subject:From:To:Cc:Date:Message-ID:
	 In-Reply-To:References:X-sashiko-severity:Content-Type:
	 Content-Transfer-Encoding:MIME-Version;
	bh=iDh60H3ks/kqRSgCJgltKakiighhi5wl+sEojbtQ/eY=;
	b=UQrZzFvdwPsC211Pdr06IzO7akp4aJkKNKNIUX+PcGj2TsovUjFTk3425PSOB3xdRwRO
	 kMkyFw1puKeE1kkER2fNdpdFrd812So4fznFZO3cLDm+nLJ5DlnQh8BSXN+e4/gBDvcBM
	 YL/QpTYKiPOi6uHcm0DFFwmS7VopmjOR/BWfRJItfSClAUgW4lf9yxTUgEtqnUKL6Uvtq
	 BZh/+OQWxltONCHHq0ZzelNvAuhUKeNYdE0NfHw+jrE5oVDf2NvjK9Nz+Hs27wynGFV2c
	 YavyaVZGNGJV5EK0jpo48VaPP7udGgnc1n8VMyAxg2Z1IvlkrC+X1jdBP2+mEcD19gg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=hG3t1IGE;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0384D606A333
	for <mptcp@lists.linux.dev>; Wed, 23 Dec 2026 04:08:40 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=hG3t1IGE
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 658C21F000D9;
	Wed, 23 Dec 2026 04:08:40 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797998920;
	bh=iDh60H3ks/kqRSgCJgltKakiighhi5wl+sEojbtQ/eY=;
	h=Subject:From:To:Cc:Date:In-Reply-To:References;
	b=hG3t1IGEYTMFfu0VhXatEa0kbRXsFE8NifjdqSr0/z+chZzjpIYn0ou9y/GWa54pt
	 iIXjCNJebE2wwsO6AYyR1rTasV6zJQjJL+WJfrXZgbaseWDRsNP9+64mkvxblOkj0J
	 1uAP8qf+u85jRzGzLfc0xwBo1w5YDOlTwHRxCKjX3dIKPwfOoWm3ev+k7SyFFh9k5M
	 2nBUnm9VZ8wVIzb9Z9J8M1vUm00XkNQA40e4A8IT+2TvlsjRJ9iJsgCLV1d6WYU1Gq
	 eqTuzc30nkSG+p8so381cw6GDLAVBf+lW1cuynN3ukfC7IkgH/in/+VqCw0Z4piMhp
	 oKT0qKY7E3sUA==
Subject: Re: [PATCH mptcp-net v7 07/15] mptcp: pm: userspace: allow announcing
 ID0 addr
From: netdev-bot+sashiko@kernel.org
To: matttbe@kernel.org
Cc: mptcp@lists.linux.dev, geliang@kernel.org, kuba@kernel.org
Date: Wed, 23 Dec 2026 04:08:39 +0000
Message-ID: <179799891989.3131.6707185178516490042@kernel.org>
In-Reply-To: <20261221-mptcp-pm-userspace-id0-case-v7-7-afe925038cce@kernel.org>
References: <20261221-mptcp-pm-userspace-id0-case-v7-7-afe925038cce@kernel.org>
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

- [Low] In net/mptcp/pm_userspace.c, mptcp_pm_nl_announce_doit() no
  longer rejects addr.id == 0.
- [Low] After this patch, mptcp_pm_nl_announce_doit() can create an ID0
  local entry that carries a port.

--

mptcp: pm: userspace: allow announcing ID0 addr

This patch removes the check in mptcp_pm_nl_announce_doit() that rejected
MPTCP_PM_CMD_ANNOUNCE requests with an address ID of 0. It relies on the
initial ID0 entry now being in the userspace PM local address list. An ID0
announcement that does not match that entry is then rejected by
mptcp_userspace_pm_append_new_local_addr().

Link: https://datatracker.ietf.org/doc/html/rfc8684#section-3.4.1-13 [1]

> diff --git a/net/mptcp/pm_userspace.c b/net/mptcp/pm_userspace.c
> index b2f36daf16166..d7fe6b15fcf6f 100644
> --- a/net/mptcp/pm_userspace.c
> +++ b/net/mptcp/pm_userspace.c
> @@ -241,12 +241,6 @@ int mptcp_pm_nl_announce_doit(struct sk_buff *skb, struct genl_info *info)
>  	if (err < 0)
>  		goto announce_err;
>  
> -	if (addr_val.addr.id == 0) {
> -		NL_SET_ERR_MSG_ATTR(info->extack, addr, "invalid addr id");
> -		err = -EINVAL;
> -		goto announce_err;
> -	}
> -

[Severity: Low]
Was this check also the only thing rejecting an ANNOUNCE request that has
no MPTCP_PM_ADDR_ATTR_ID in the nested address?

mptcp_pm_parse_entry() memsets the entry. The ID is only filled in when the
attribute is present:

net/mptcp/pm_netlink.c:mptcp_pm_parse_pm_addr_attr() {
    ...
	if (tb[MPTCP_PM_ADDR_ATTR_ID])
		addr->id = nla_get_u8(tb[MPTCP_PM_ADDR_ATTR_ID]);
    ...
}

With this check gone, a missing ID is handled exactly like an explicit
ID 0:

  - If the initial ID0 entry exists and the address matches it (port 0),
    ADD_ADDR is sent with ID 0.

  - If the address differs, the request fails with the generic "did not
    match address and id" message, not a missing attribute error.

  - If no ID0 entry exists (it was removed, its allocation failed in
    mptcp_pm_userspace_created(), or the daemon acted before the "created"
    event), a new ID0 entry is created for whatever address was given.
    That happens in this branch of
    mptcp_userspace_pm_append_new_local_addr():

		} else {
			id = entry->addr.id;
		}

Before this patch, all three cases returned -EINVAL. Also,
announce_addr() in tools/testing/selftests/net/mptcp/pm_nl_ctl.c treats
the ID as mandatory.

Could the code check tb[MPTCP_PM_ADDR_ATTR_ID] for presence and report a
missing ID with NL_SET_ERR_ATTR_MISS()? Explicit ID0 announcements would
still work, and requests that omit the ID would still be rejected.

[Severity: Low]
Can this now create an ID0 local entry that carries a port?

Take the case where no ID0 entry exists, for example after
MPTCP_PM_CMD_REMOVE with ID 0, or before the "created" event. An ANNOUNCE
with ID 0 and port P then goes through the else branch above, and
{id 0, addr, port P} is added to the list.

Before this patch, every ID0 entry had port 0:

  - mptcp_pm_userspace_created() sets the port to 0.
  - mptcp_pm_nl_subflow_create_doit() forces the port to 0 for ID 0.
  - ID 0 is never allocated dynamically.

The commit message says that "if the ID is set to 0, but the address or
port doesn't match with the existing one, an error will be returned".
When there is no existing ID0 entry, there is nothing to check the port
against.

This seems to conflict with mptcp_pm_nl_subflow_create_doit():

net/mptcp/pm_userspace.c:mptcp_pm_nl_subflow_create_doit() {
    ...
	/* The ID0 entry has no port: this one is only for the new subflow */
	if (!entry.addr.id)
		entry.addr.port = 0;

	err = mptcp_userspace_pm_append_new_local_addr(msk, &entry, false);
    ...
}

Once the {id 0, port P} entry is in the list, mptcp_addresses_equal() with
use_port set to true fails on the port, but the IDs still match. So
mptcp_userspace_pm_append_new_local_addr() returns -EINVAL:

  MPTCP_PM_CMD_REMOVE id 0
  MPTCP_PM_CMD_ANNOUNCE id 0, addr A, port P
  MPTCP_PM_CMD_SUBFLOW_CREATE local id 0, addr A
    -> "did not match address and id", -EINVAL

Does that leave the daemon unable to create a subflow from its ID0 address
until it removes ID0 again?

is_init_id0() also decides only from the ID and the port:

static bool is_init_id0(struct mptcp_pm_addr_entry *entry)
{
	return entry->addr.id == 0 && entry->addr.port == 0;
}

So an announced ID0 entry with a port is counted in local_addr_used and
shows up in dumps. Other ID0 entries are not. Not counting or dumping
port-less ID0 entries is intended, per "mptcp: pm: userspace: don't dump
initial ID0" and "mptcp: pm: userspace: ID0 is not part of
local_addr_used". The question is only about ID0 entries that have a
port. The ID0 exception in the subflow destroy path is removed later in
the series by "mptcp: pm: userspace: keep addr on subflow destroy".

The commit message cites the in-kernel PM. There, ID0 is only used for the
initial address without a port, in
mptcp_pm_create_subflow_or_signal_addr():

		/* Special case for ID0: set the correct ID */
		if (local.addr.id == msk->mpc_endpoint_id && !local.addr.port)
			local.addr.id = 0;

Should an ANNOUNCE with ID 0 also reject a non-zero port?

>  	if (!(addr_val.flags & MPTCP_PM_ADDR_FLAG_SIGNAL)) {
>  		NL_SET_ERR_MSG_ATTR(info->extack, addr, "invalid addr flags");
>  		err = -EINVAL;

-- 
Sashiko AI review · https://netdev-ai.bots.linux.dev/sashiko/#/patchset/20261221-mptcp-pm-userspace-id0-case-v7-0-afe925038cce%40kernel.org
