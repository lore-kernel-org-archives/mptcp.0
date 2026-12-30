Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798657312;
	b=zahZz02G9MZWW1kizzpO7Jte8NlqmhQcXKQq5R2lZIDkYYYv1tnTgsLDEWUJl9xLFCxl
	 A5rrTDQc1OsdwA45x7UHxusFf9M7GG60MzTzLuiGte4mSSSC3+SiS52eB5G6nviskgEdn
	 ivj2CVakBSIHj2okqzmSO23xInN6wTqbZ9XwML7coIcc7VamSP6pcM4JsCRQxlQSJozVl
	 gaQCI6nyZv8w/vthOB+9gggHQi62qRMMMZ+2XXwIAjicaJ72Lu01M2SKvAskr2ctThOqj
	 fw9Rw609hchDiU2bRg61Do3PNOs7+sgq/jgkeyv62qNKnU+qB30WP16xT2Xg4dafvlg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798657312;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=bTP0EiRaYQCApQ+SQRp9NWMuvvvUn+109Diz9IoWE8M=;
	b=KwP9FBkBG8PUbzln2thxzg7A7m3OKk/SG8SLZgCnV6dEKXsQgOT4jDMUgIdUPnwNoaFf
	 5j/sQGHW2faxzw+Vf8yGzGAWUDFsysf9W2SUJd2Aek2j3fLXSEguo2ECv9TrPBfPi9j1J
	 RNPE6N4R2TF2Jk5NiXtFBBZSNpyWTtDN4fojNlQh/THz88nxq1jIxA/yVD9lZmE16qDi2
	 7w6XvmV4dcMMJStLHqR87vIHRXqZSuHFSAZ1QgFdwF3jrXNP+c6VWLTbvuwv0oSjlZvk4
	 fmUw9J5LhLzNRUs/+y0vdpN1ITBQcWp+1X4XF9PWNOEvU/wyg8kIi1J7dT8DlKJZRiQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=LmPDaG06;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A85E9606A683
	for <mptcp@lists.linux.dev>; Wed, 30 Dec 2026 19:01:52 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=LmPDaG06
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 701BE1F000DB;
	Wed, 30 Dec 2026 19:01:52 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798657312;
	bh=bTP0EiRaYQCApQ+SQRp9NWMuvvvUn+109Diz9IoWE8M=;
	h=From:Subject:Reply-To:To:In-Reply-To:References:Date;
	b=LmPDaG06IIv0Olf0S538DRkLvKUDjttmRRHlqFXjjvq1M/clsxQKHj10Cy1hBsccP
	 s0Ver0yhaIpQt7KUX8xDr9VbAfn+FYuXHh2qHstHbxpKnJobRRdAWR4RK9Y+jW6dAT
	 JzaE7PmMAjdlvTkqyNYYG0c+Z+tbJ/ODTnp+JVmpwjRIJPMb4fwafpw7sI1Ta6b4Yq
	 aMxbV33Z1kldfZuXAe4M0eWS0KdQLjhrQGQhNFYYCKc+s2+OdUnAX7V3gqopsQ8zEn
	 H140GgU+b72ShzfRsKOB/PvBGMRa8uoOASNhKL4ruDTnvMpGX1BDKJb0X4MTk+YxF8
	 MO6FbW1nEp4fw==
Message-ID: <sashiko-outbox-293231@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH mptcp-next mptcp-net v11 14/21] mptcp: pm: count
 re-announced addr only once
Reply-To: sashiko-reviews@lists.linux.dev
To: =?utf-8?b?TWF0dGhpZXUgQmFlcnRzIChOR0kwKQ==?= <matttbe@kernel.org>, "MPTCP
 Linux" <mptcp@lists.linux.dev>
In-Reply-To: <20261230-mptcp-pm-userspace-id0-case-v11-14-22f201fcdea3@kernel.org>
References: <20261230-mptcp-pm-userspace-id0-case-v11-0-22f201fcdea3@kernel.org>
 <20261230-mptcp-pm-userspace-id0-case-v11-14-22f201fcdea3@kernel.org>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
X-Mailing-List: mptcp@lists.linux.dev
List-Id: <mptcp.lists.linux.dev>
List-Post: <mailto:mptcp@lists.linux.dev>
List-Help: <mailto:mptcp+help@lists.linux.dev>
List-Subscribe: <mailto:mptcp+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:mptcp+unsubscribe@lists.linux.dev>
List-Owner: <mailto:mptcp+owner@lists.linux.dev>
Precedence: list
MIME-Version: 1.0
Date: Wed, 30 Dec 2026 19:01:50 +0000

Thank you for your contribution! Sashiko AI review found 1 potential
issue to consider:
- [Low] mptcp: u8 wraparound of add_addr_signaled in
  mptcp_pm_announced_alloc()
--

commit eb8bcdc686566ee6ba1931ee8e26aec21d7abf2a
Author: Matthieu Baerts (NGI0) <matttbe@kernel.org>

mptcp: pm: count re-announced addr only once

This commit moves the increment of msk->pm.add_addr_signaled into
mptcp_pm_announced_alloc() so that re-announcing an already-tracked
address does not increment the counter again.

> diff --git a/net/mptcp/pm.c b/net/mptcp/pm.c
> index ae1fef681fbcc..f146d1887328d 100644
> --- a/net/mptcp/pm.c
> +++ b/net/mptcp/pm.c
> @@ -455,6 +455,7 @@ bool mptcp_pm_announced_alloc(struct mptcp_sock *msk,
>  		return false;
> =20
>  	list_add(&add_entry->list, &msk->pm.anno_list);
> +	msk->pm.add_addr_signaled++;

[Severity: Low]
Can msk->pm.add_addr_signaled wrap around from 255 to 0 here?

Since commit "mptcp: pm: userspace: allow announcing ID0 addr",
mptcp_pm_nl_announce_doit() allows announcing ID 0 alongside IDs 1..255,
so up to 256 distinct entries can be on msk->pm.anno_list at once.

Because add_addr_signaled is a u8, announcing the 256th address wraps it
to 0, so mptcp_diag_fill_info() reports mptcpi_add_addr_signal as 0.
Removing an announced address then underflows it back to 255.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261230-mptcp-pm-u=
serspace-id0-case-v11-0-22f201fcdea3@kernel.org?part=3D14
