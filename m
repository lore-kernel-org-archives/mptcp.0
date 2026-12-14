Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797268665;
	b=sDDrJlTPzeqFM/+Mu5M2ASlaLHHGinAnzoY9WTWuZIj9oiOQvFIA9km9R2SC5gUQKS1j
	 TBFmeBB34JsmSY/YXDjjjHndVj1Fz3RXHc26HkQWYQP6Bw5EVibYNQPFwYfWPbl9o5Z4c
	 Yi9LY1xW+F5UQxaTvklbtm71lxNU8BYTjb8c+bD978dfLi64wZ3RzmKRaGHFRVTSGFdDP
	 TLO+/Yx2cSXMkFYOLT6tjrmIGZSr8yL99OsLVQT6ix62jPiwxlvbUBiEFbp6Plo2xG4gt
	 V+NuDQmc+rbxau97OovtWAOKzJETFeVCQd5/K7pSTQYNvnWOePTTu0oeqlsggBt3iVg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797268665;
	h=Received:DKIM-Signature:Date:From:To:Cc:Message-ID:In-Reply-To:
	 References:Subject:MIME-Version:Content-Type:
	 Content-Transfer-Encoding:X-Correlation-ID;
	bh=qOErhGkj8htwvayQQoxBvdLDpH2PF1INj1VKt7W/mSI=;
	b=btAg3e98QCbNJFZegIR9RIxOtaoAC+/Elt2RawlkIZ0S2KZxdBG41CGTFiJpkOvRoyCW
	 OGWID++Lie85vkz62DIZowZumvJxFCNMl8/X9oX3zjJVcpLVOQblBwYxpTUfQogJ53zur
	 hcXnVhjHDkoBmLB0EdOu7Ur7B07pybBdAv/8NiQxKM4i2F8UngaXIfWaQ/jPiaTu/Za7o
	 rnVfSicy1Yu4f62YX8kTTtm+czibhUlVWGLXDKIZ53PAx3OrgEyPW1jv7ZX+dHmgxDJqm
	 nISPB3LqMPam9OCntSWn1SaFLvX/MnG5xECsUBXgB03bhpd2vd4zzE8k36MjhIibpdQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=X9t0hDIO;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0265D606A31D;
	Mon, 14 Dec 2026 17:17:44 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=X9t0hDIO
Received: by smtp.kernel.org (Postfix) with ESMTPSA id CBFD11F00936;
	Mon, 14 Dec 2026 17:17:40 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797268664;
	bh=qOErhGkj8htwvayQQoxBvdLDpH2PF1INj1VKt7W/mSI=;
	h=Date:From:To:Cc:In-Reply-To:References:Subject;
	b=X9t0hDIOoM0NnCL72wMq7EEswiHmgCb9VVots9Sr9vokriSQy1yQ/01zmTUUeC/lH
	 IlxOb2cJ7J34sfnGwVeyPTSB408jGc7RtFy6GKpw0isiRvfwS2AJVDL9qhVUb+Rgo9
	 jDQ53pPtQR6dZ5hSnf6N6SVxCw693S+NVR8ZkPtGXEOSUKhTR1THWF8vUGEY75DBZY
	 +vkLLE5fnhWec/Ln2uipOTFid4pPWfrHtVBOwkmbdFE7UXcPa+bTUcBQMjn5RGGkIe
	 wKJDwxs9/KbZOzaRYUUM4OwIZVzyHocBTIFq/8Bz0eVsNP+nRzzlEJVE9gIfbdt4ne
	 MqtelVRBDBKOw==
Date: Mon, 14 Dec 2026 18:17:36 +0100
From: Matthieu Baerts <matttbe@kernel.org>
To: netdev-bot+sashiko@kernel.org
Cc: kyuwon.cho@skku.edu, martineau@kernel.org, geliang@kernel.org,
	davem@davemloft.net, edumazet@kernel.org, kuba@kernel.org,
	pabeni@redhat.com, willemb@google.com, horms@kernel.org,
	kalpan.jani@mpiricsoftware.com, wpasupplicant.patchew@gmail.com,
	sashiko-bot@kernel.org, netdev@vger.kernel.org,
	mptcp@lists.linux.dev
Message-ID: <1e94f79a-6a29-4586-a520-83e7167bc4b9@kernel.org>
In-Reply-To: <179677468152.3148.12515911186153492205@kernel.org>
References: <179654229702.483753.14916978481562491065@skku.edu> <179677468152.3148.12515911186153492205@kernel.org>
Subject: Re: [PATCH net v2] mptcp: pm: keep port-specific endpoints from
 becoming ID 0
X-Mailing-List: mptcp@lists.linux.dev
List-Id: <mptcp.lists.linux.dev>
List-Post: <mailto:mptcp@lists.linux.dev>
List-Help: <mailto:mptcp+help@lists.linux.dev>
List-Subscribe: <mailto:mptcp+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:mptcp+unsubscribe@lists.linux.dev>
List-Owner: <mailto:mptcp+owner@lists.linux.dev>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: quoted-printable
X-Correlation-ID: <1e94f79a-6a29-4586-a520-83e7167bc4b9@kernel.org>

Hello,

@Kyuwon: please always reply to sashiko's emails.

09 Dec 2026 01:04:43 netdev-bot+sashiko@kernel.org:

>> diff --git a/net/mptcp/pm_kernel.c b/net/mptcp/pm_kernel.c
>> index f7396628490e3..0c16812c4d366 100644
>> --- a/net/mptcp/pm_kernel.c
>> +++ b/net/mptcp/pm_kernel.c
>
> [ ... ]
>
>> @@ -368,7 +369,7 @@ static void mptcp_pm_create_subflow_or_signal_addr(s=
truct mptcp_sock *msk)
>>
>> =C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0 /* Special case for ID0: set =
the correct ID */
>> =C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0 endp_id =3D local.addr.id;
>> -=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0 if (endp_id =3D=3D msk->mpc_endpoi=
nt_id)
>> +=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0 if (endp_id =3D=3D msk->mpc_endpoi=
nt_id && local.addr.port =3D=3D 0)
>> =C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0 local=
.addr.id =3D 0;
>
> [Severity: Medium]
> With this port check, a port-bearing endpoint whose ID equals
> msk->mpc_endpoint_id is now announced with its real ID. Does the reverse
> mapping still agree with that?
>
> mptcp_endp_get_local_id() only compares IDs:
>
> net/mptcp/pm_kernel.c:mptcp_endp_get_local_id() {
> =C2=A0=C2=A0=C2=A0 return msk->mpc_endpoint_id =3D=3D addr->id ? 0 : addr=
->id;
> }
>
> The RM_ADDR and rm_subflow lists are built with this helper in
> mptcp_pm_remove_announced(), mptcp_nl_remove_subflow_and_signal_addr() an=
d
> mptcp_pm_flush_addrs_and_subflows().
>
> The IDs can match because msk->mpc_endpoint_id is not reset on flush:
>
> - mptcp_pm_flush_addrs_and_subflows() refills id_avail_bitmap and clears
> =C2=A0 local_addr_used, but leaves mpc_endpoint_id unchanged.
> - MPTCP_PM_MPC_ENDPOINT_ACCOUNTED stays set, so mptcp_mpc_endpoint_setup(=
)
> =C2=A0 does not run again.
> - mptcp_pm_nl_flush_addrs_doit() resets pernet->next_id to 1.

This part is addressed by another patch sent by Kyuwon. So no new
version needed.

(I wonder if another reset is not needed in the disconnect part, but
that's a different problem, I will check that later.)

Cheers,
Matt
