Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798784413;
	b=WvBIB63c5emu4kw/lGrEtS4KDyTqzBoaQ2Uo7MOnRJvY7gJNCbYcQFh21+uH6MRXDWrB
	 S/QwDN0DXlrp2PGVVhd7t8ezWv6xpSSng4B8DNbTnRejk/Uoxn1eGK5W1O5pfD3rjjX17
	 U9C7uqZPfIDTHv6WwWHVw06gln8pJNr8NEdTrYSGlbn2iV8RU89QuiGSdjDgfqErmWKc+
	 8FrOgoLvUSvpNHS3Oe+iCQg6J3Ex9eZh1U+Ppc5S/idWr2Z1SXd8swlSp1Sl+yjDv1/1g
	 43tMNJKB+nvA+IlNLq5x9s7Fi3awjxCWVEq/OMmiBSdY6ZpVbujiFkOWEh/8QMlMD0g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798784413;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=mqedYHqUlj0UGqDRBq43I6RhEZno9jUItysdTa0a2lM=;
	b=E9+1f/cB0bQ06HhS4FCUB5dInkUm2W/Lp1gFORPZTx7KtvDRnpBbH5uyWlIUpDCZOiRF
	 93Iz4Pq8WmYzsbQvodEOzvYUp53r0X9QIw1zkidkJ2Va5SruBjUOZ1oIYiGP5LCIchwXJ
	 L7ybNX2AGwkJESnvj/tDkg8/GEDHQfrPh4Ttq0Byh3+iR4aYqridmTzxkvAnAQ8gZQSNC
	 Vacr7IyBeEFPXCPjr04u60NJ64R8X/884FJN3uZyL4LOJ6jqgSZDkU7RRpqifOOkqO11W
	 xKeF13Ci7Vhdpuch8Mmom5jW+P/7vLtZiOsUectj+QxRrrkGo2gOrsr9rXNjZ2YIUeQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=dKGXwNnp;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 49660606A31F
	for <mptcp@lists.linux.dev>; Fri,  1 Jan 2027 06:20:12 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=dKGXwNnp
Received: by smtp.kernel.org (Postfix) with ESMTPSA id AFA941F000CA;
	Fri,  1 Jan 2027 06:20:12 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798784412;
	bh=mqedYHqUlj0UGqDRBq43I6RhEZno9jUItysdTa0a2lM=;
	h=From:Subject:Reply-To:To:In-Reply-To:References:Date;
	b=dKGXwNnpJfbh0iX678hhFO5HSdQfIwyY1IFA3lIwiHXNRJ5VIRKAi+K/IYPUQcZJp
	 rliL43tWvhJm/x0ArKpToGvUV7D8XTc6jJrOOObwPYS5bCUbgJoyF90iTSdBImJNPg
	 NlkdhQSwnd8aydfPfJzx5hDg3Yfmqfp2lc6f73QtMY5Ys421pFCFKMpBBwrvYJRI6c
	 dKZUrxs6sXjFsRhtdE0zityl+Km3n8+rmhF+eOH6UerFbjhcCnKzrweZvLepUh1Onu
	 iwDwKRimv+P7pmIPBT7Z11bguieAz1w+BiJ4Uk45l3hRUD+nogTFNpzat/qwY+ZKuv
	 qmzdXws5BxR5w==
Message-ID: <sashiko-outbox-294529@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH mptcp-next v11 1/2] mptcp: sched: add subflow avoid flag
 for BPF schedulers
Reply-To: sashiko-reviews@lists.linux.dev
To: "Kalpan Jani" <kalpan.jani@mpiricsoftware.com>, mptcp@lists.linux.dev
In-Reply-To: <20270101060105.465640-2-kalpan.jani@mpiricsoftware.com>
References: <20270101060105.465640-1-kalpan.jani@mpiricsoftware.com>
 <20270101060105.465640-2-kalpan.jani@mpiricsoftware.com>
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
Date: Fri, 01 Jan 2027 06:20:12 +0000

Thank you for your contribution! Sashiko AI review found 1 potential
issue to consider:
- [Low] mptcp: undisclosed scheduled cleanup on error in
  net/mptcp/sched.c
--

commit 773ba07841ff0348bf92aff16997ac5fb53f5fb3
Author: Kalpan Jani <kalpan.jani@mpiricsoftware.com>

mptcp: sched: add subflow avoid flag for BPF schedulers

This commit adds a subflow avoid flag to struct mptcp_subflow_context,
exposes it via MPTCP socket diagnostics, and exports
mptcp_subflow_set_avoid() as a BPF kfunc.  It also clears scheduled
subflows on scheduler errors in mptcp_sched_get_send() and
mptcp_sched_get_retrans().

> diff --git a/net/mptcp/sched.c b/net/mptcp/sched.c
> index 1e59072d478c9..98ae6fb1fee22 100644
> --- a/net/mptcp/sched.c
> +++ b/net/mptcp/sched.c

[ ... ]

> +static void mptcp_sched_clear_scheduled(struct mptcp_sock *msk)
> +{
> +	struct mptcp_subflow_context *subflow;
> +
> +	mptcp_for_each_subflow(msk, subflow) {
> +		if (READ_ONCE(subflow->scheduled))
> +			mptcp_subflow_set_scheduled(subflow, false);
> +	}
> +}

[ ... ]

> @@ -188,17 +206,23 @@ int mptcp_sched_get_send(struct mptcp_sock *msk)
>  	}
> =20
>  	if (msk->sched =3D=3D &mptcp_sched_default || !msk->sched)
> -		return mptcp_sched_default_get_send(msk);
> -	return msk->sched->get_send(msk);
> +		err =3D mptcp_sched_default_get_send(msk);
> +	else
> +		err =3D msk->sched->get_send(msk);
> +
> +	if (err)
> +		mptcp_sched_clear_scheduled(msk);
> +
> +	return err;
>  }

[ ... ]

> @@ -208,8 +232,14 @@ int mptcp_sched_get_retrans(struct mptcp_sock *msk)
>  	}
> =20
>  	if (msk->sched =3D=3D &mptcp_sched_default || !msk->sched)
> -		return mptcp_sched_default_get_retrans(msk);
> -	if (msk->sched->get_retrans)
> -		return msk->sched->get_retrans(msk);
> -	return msk->sched->get_send(msk);
> +		err =3D mptcp_sched_default_get_retrans(msk);
> +	else if (msk->sched->get_retrans)
> +		err =3D msk->sched->get_retrans(msk);
> +	else
> +		err =3D msk->sched->get_send(msk);
> +
> +	if (err)
> +		mptcp_sched_clear_scheduled(msk);
> +
> +	return err;
>  }

[Severity: Low]
Should the mptcp_sched_clear_scheduled() error-path cleanup in
mptcp_sched_get_send() and mptcp_sched_get_retrans() be split into a
separate commit, or at least mentioned in the commit message?  Clearing
subflow->scheduled when a scheduler callback returns an error is a
behavioral change unrelated to the avoid flag.

mptcp_sched_clear_scheduled() also duplicates the identical loop under
the clear_scheduled label in __mptcp_retrans() in net/mptcp/protocol.c,
which could share the same helper.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20270101060105.4656=
40-1-kalpan.jani@mpiricsoftware.com?part=3D1
