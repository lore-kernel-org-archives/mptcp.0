Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798802246;
	b=qIP7JZie4OdsWCHWVEPSUOxdJKxQw/C4f5NliRW/SJu5AfiXgO2pXGQr1Y/MJRBliowF
	 V3EXPNcALzSbuIp4fJolaJZjYpnwr4EGW0yHE9hDLsIEyKosDmcoJo1ZhywPZ2COpkY+o
	 jUgXNLrJGRR/K8+i6TjzRSL2UT7OYKo4ZAqX1IucFYhN4aEK7ioBe5bMJPw0Id4ZZ21FL
	 rM6gCYGhlYIAU+jSAGsNDySWZWSYNwcexhCPJZawq6vXblXZV83vKswds9SFWMjwlIlFs
	 6p4wwskqNqF4ilvSgQHxo6iJ3XR+ykB6S98qM/VrNlynhiSUC9rkgq9YVrAVFDhegXA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798802246;
	h=Received:DKIM-Signature:Subject:From:To:Cc:Date:Message-ID:
	 In-Reply-To:References:X-sashiko-severity:Content-Type:
	 Content-Transfer-Encoding:MIME-Version;
	bh=Cb/vKaCW4YxqlyNKzejaiVEVx19MNw3xiauiAFODN78=;
	b=qE6RQzpvxQgKL1VLr4ngDePE4+KpWr+pHnzW+p80Mi7Wnr/Qwd6ZG2uiexkIWYfq3GwQ
	 t21gl0c9vrqi65fWDxHLisDGwfyDF181d42/2YqZ8b+ySffrnSPulfaTnPOHK912KUV+F
	 IO7Ljr4H6+4iIySXaq6eb4+CuQGPUQUwAsG/ImBXhuXcbKOH8OEEek+orHNBe824Yn6Y/
	 Ja6TLWNPddLrJ06u8IfEYAYCQrh/iwprley0+fPv84PEQlltzZMWaOkHcEhT8nA5vyVzX
	 C7g37JKdML9jGufQsR5x8cSAtMYeSZjhF6B+eah2p63dcaZbQO8PWkW3LOznWjUpqwA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=QTBN4E7i;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 993C2606A31F
	for <mptcp@lists.linux.dev>; Fri,  1 Jan 2027 11:17:26 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=QTBN4E7i
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 088001F000C4;
	Fri,  1 Jan 2027 11:17:25 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798802246;
	bh=Cb/vKaCW4YxqlyNKzejaiVEVx19MNw3xiauiAFODN78=;
	h=Subject:From:To:Cc:Date:In-Reply-To:References;
	b=QTBN4E7iXGs9m0zMYwMEBdkKGEmURPlhOgEuUIV8/+/78D/ZlCjMvcW3W1oL1g0Uj
	 ofTq1AAS+m0e5bsDgTsm/qcwqjgWfZ1v+dxc056ctyh7tsUkzySbhSLjZme0Vv0QLc
	 9u1tR3IBviE/Wz5rKJxT9gMzoh6NWMN2jKF5wi6XBpmiTJ3RpwYU4bkseZp3zoGXBZ
	 t1p2LydjkZ+E3c3WR9Y85xVtZYNnQiU1Ttq1C/tWGpiTRiYAO9yELC8LkoHSatOKkm
	 vz/tUp+WLh6ceto85HVjNgk81w9o4xWJzEeElAQdlBIaSnlSnfFFSWV5cMqhkBXkuV
	 c/k+eJXzfmqNA==
Subject:
 Re: [PATCH mptcp-net v11 03/21] mptcp: pm: userspace: don't dump initial ID0
From: netdev-bot+sashiko@kernel.org
To: matttbe@kernel.org
Cc: mptcp@lists.linux.dev, geliang@kernel.org, kuba@kernel.org
Date: Fri, 01 Jan 2027 11:17:25 +0000
Message-ID: <179880224559.3131.14741994531919335608@kernel.org>
In-Reply-To: <20261230-mptcp-pm-userspace-id0-case-v11-3-22f201fcdea3@kernel.org>
References: <20261230-mptcp-pm-userspace-id0-case-v11-3-22f201fcdea3@kernel.org>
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

- [Low] The commit message says "All ID0 entries without a specific port
  are linked to the initial address and port" to justify hiding ID0…
- [Low] With this patch, the 'do' and 'dump' variants of
  MPTCP_PM_CMD_GET_ADDR give different views of the same userspace PM…

Pre-existing issues:
- [Low] This problem wasn't introduced by this patch, but the YAML spec
  for get-addr lists no request attributes for the dump operation, while…

--

mptcp: pm: userspace: don't dump initial ID0

This commit skips ID0 entries without a port when dumping the userspace PM
local address list. This keeps the previous behaviour, and matches the
in-kernel PM, now that the initial address is stored in that list. The ID0
entry can still be retrieved by asking for ID 0 explicitly.

> All ID0 entries without a specific port are linked to the initial
> address and port: they are not dumped either, even if they have been
> (re-)created by the userspace daemon, e.g. with a new subflow using the
> ID0, which was dumped before. Such entry can still be retrieved by
> asking for the ID 0 explicitly.

[Severity: Low]
Is it accurate to say that all ID0 entries without a specific port are linked
to the initial address and port?

The helper used by the new check in mptcp_userspace_pm_dump_addr() only looks
at the ID and the port, not at the address:

net/mptcp/pm_userspace.c:is_init_id0() {
	return entry->addr.id == 0 && entry->addr.port == 0;
}

If the list has no ID0 entry, a subflow creation request can use ID 0 with
another local address. The port is then cleared before the entry is stored:

net/mptcp/pm_userspace.c:mptcp_pm_nl_subflow_create_doit() {
	...
	/* The ID0 entry has no port: this one is only for the new subflow */
	if (!entry.addr.id)
		entry.addr.port = 0;
	...
	err = mptcp_userspace_pm_append_new_local_addr(msk, &entry, false);
	...
}

The list can be without an ID0 entry if the GFP_ATOMIC allocation in
mptcp_pm_userspace_add_id0() failed, or if the daemon acted before that
function ran. In the second case, mptcp_pm_userspace_add_id0() keeps the
existing entry without checking its address:

	/* The userspace daemon might have already added an ID0 entry */
	if (mptcp_userspace_pm_lookup_addr_by_id(msk, 0))
		goto out;

In these cases, wouldn't an address supplied by the daemon, and different
from the initial one, be left out of the dump, while it was dumped before?

This also looks easier to reach later in the series, once the ID0 entry can be
removed with MPTCP_PM_CMD_REMOVE and replaced by another address.

The "without a specific port" part is also a bit confusing: is there any path
storing an ID0 entry with a port?

Could the commit message say that all ID0 entries are hidden whatever their
address is, or could the filter compare the entry with the actual initial
address?

> diff --git a/net/mptcp/pm_userspace.c b/net/mptcp/pm_userspace.c
> index 94530719e101a..4f6471e061336 100644
> --- a/net/mptcp/pm_userspace.c
> +++ b/net/mptcp/pm_userspace.c
> @@ -685,7 +685,7 @@ int mptcp_userspace_pm_dump_addr(struct sk_buff *msg,
>  	lock_sock(sk);
>  	spin_lock_bh(&msk->pm.lock);
>  	mptcp_for_each_userspace_pm_addr(msk, entry) {
> -		if (test_bit(entry->addr.id, bitmap->map))
> +		if (is_init_id0(entry) || test_bit(entry->addr.id, bitmap->map))
>  			continue;

[Severity: Low]
This isn't a bug, but could this exception be documented somewhere visible to
users of the interface?

With this check, the do and dump variants of MPTCP_PM_CMD_GET_ADDR give
different views of the same list when a token is given. The dump skips the ID0
entry here, while mptcp_userspace_pm_get_addr() still returns it:

	entry = mptcp_userspace_pm_lookup_addr_by_id(msk, id);
	if (entry) {
		*addr = *entry;
		ret = 0;
	}

The commit message explains that this is deliberate, but the get-addr entry in
Documentation/netlink/specs/mptcp_pm.yaml only has this for both variants:

      doc: Get endpoint information

A daemon rebuilding its state from a dump has no documented hint that ID 0 has
to be queried separately.

Would a sentence in the get-addr doc, or a comment above this check, make
sense?

[Severity: Low]
This is a pre-existing issue, not introduced by this patch, but should the
YAML spec list the token as a request attribute for the get-addr dump?

mptcp_userspace_pm_dump_addr() is only reached when the token is present in
the dump request:

net/mptcp/pm_netlink.c:mptcp_pm_dump_addr() {
	...
	if (info->attrs[MPTCP_PM_ATTR_TOKEN])
		return mptcp_userspace_pm_dump_addr(msg, cb);
	return mptcp_pm_nl_dump_addr(msg, cb);
}

In Documentation/netlink/specs/mptcp_pm.yaml, the get-addr dump has no request
section, unlike the do variant:

      dump:
        reply:
          attributes:
            - addr

User-space code generated from the spec then has no documented way to request
a per-connection dump.

The notes below the --- line already mention this, and say that adding the
attribute changes the generated policies. Could it be handled in a separate
patch?

-- 
Sashiko AI review · https://netdev-ai.bots.linux.dev/sashiko/#/patchset/20261230-mptcp-pm-userspace-id0-case-v11-0-22f201fcdea3%40kernel.org
