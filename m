Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.222.179
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1795950407;
	b=Rma9sKzNQqkFXuC/9bKXeF3QZ+M3wzT3WvdGorfHb86vbBY3p9cwHy94H9ySXK+0RVdO
	 YlMQQrFBxUxZm7GMIcmIEzk21goQU5wPd5q2XOeoHpGpBspLyboMjbaBw1BYqGmMeeaPp
	 rqLDS7L1Ak1lULV8n/FAxfhXUNH/7XHxZy8DPUjv7gzYHTLlVoR4Rgzo4B1r3pKWBfL+b
	 ujSsZHUGHSC/aJgJztq9subp/DByhD5NUII9BoU5/ncbABRqATwoFNg1KwfgR1LPYu7O5
	 yhE21LDU1UbRiw9w24fG0SuUmKabcAXbgBwMgLSQMHs4KYoOwdgRKNohqIRbRSPdDxg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1795950407;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Reply-To:
	 In-Reply-To:References:Subject:Message-ID:Content-Transfer-Encoding:
	 Date:MIME-Version:Content-Type;
	bh=mrmp3Gc9jb2yQU2ez1WspPiFWKv9YcQHhfYSKRpq18Y=;
	b=Om6pSMuZlP0/4pznZmFaEMl6/zPaBKSVmRjhhXL5JRQsVcqBXoCYQrmdlPUxXeU4OiRS
	 UFvUFQmr6flJ8GHw3buK950qIEWD26+nkSuKDS+bUd1SQr990CJBBC9l2Xb2Gv3rI/eVt
	 L3oTocPsOUo0rhkN4ypE9OHZWLVhLZHIGvLMidaVg0Ne/NsUOhTX1OEGxtQFeqFxWC9+S
	 ztVs4nWSimdqnOcYI6+MAmDX+x18jtyxl4V3Q1R1Ep1oGUqYJomPd1B9M+7MHadEaPBq3
	 Xkmld3YDDldNyBj302vRxU9aebQfsr/uiwDWQ3kiKGN3e2Q/Q/pSphKsi+VKdhkHw9g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=n4g9J3At;
	arc=none smtp.remote-ip=209.85.222.179
Received: from mail-qk1-f179.google.com (mail-qk1-f179.google.com [209.85.222.179])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 97FE6606A31C
	for <mptcp@lists.linux.dev>; Sun, 29 Nov 2026 11:06:46 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 97FE6606A31C
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=n4g9J3At
Received: by mail-qk1-f179.google.com with SMTP id af79cd13be357-94961bfe1a0so597167885a.3
        for <mptcp@lists.linux.dev>; Sun, 29 Nov 2026 03:06:46 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1795950405; x=1796555205; darn=lists.linux.dev;
        h=content-type:mime-version:date:content-transfer-encoding:message-id
         :subject:references:in-reply-to:reply-to:cc:to:from:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=mrmp3Gc9jb2yQU2ez1WspPiFWKv9YcQHhfYSKRpq18Y=;
        b=n4g9J3AtHy8pj7Inrzf7WNZX5d9lZSA9OGDO78Oquo2av724v13QiqDNX7KPyPn+1C
         nkp1jdRXDBwMfeaXd5SqmT/5JcU0AYL6Virl4YdS9xuhOea4Sa9NzdDcCcVTf5InZm7i
         haxR1vk34+LtAq/ZA4ZmCn5vuZBiwws37Q+3sMWTNAD4IC2rkli+0EV3yas/YW0Pv11H
         9+i3eypuaTghPD9DwHYUK3jqFHD/qZUhmglKMTLSRrzMOHwZjKpdNlcoB5I9PlDGDEvD
         PsKgaqIbds8gDS23Xmn4JEoTODfRKtrQfA5B848ofN7szKqJIwvLULmNeZFL6i8LSg8O
         WatQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1795950405; x=1796555205;
        h=content-type:mime-version:date:content-transfer-encoding:message-id
         :subject:references:in-reply-to:reply-to:cc:to:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=mrmp3Gc9jb2yQU2ez1WspPiFWKv9YcQHhfYSKRpq18Y=;
        b=yMnOd6lvhTu1BhX8AcYYhm8fAmLOwfp2afml4DrSxGOfSGinrotRd97g4b/9y98J/n
         7N+Opsq9/C2EWU5bH/hWLyF7asytWo3+TNKuqmsaFG3dMy8BYFjGjYrsRpjyi/EKwuvT
         3nNREhgCP/kW6cKdXCk1CiQQSIdpGQpCzuBirAGRu5RNq/530skw31Sw5FC67BBPVVuN
         AAPk1tjQGpfx1ZyS6XrRcY6TjfaRCKjS8mDw+VOIeAUpy7bGbkc/51I4xepOu/pwf6rD
         1valp4Fn58tY6bOLhOnsYF9dmV2DKvljZwaQEBYuiO+wQj4/TsHOulqEjySSMB/nMoJJ
         MrMQ==
X-Gm-Message-State: APuU4Z+Plsg+eUL5VQ/TsU1BUF6sOfGfxv/PEamMBSgb2v+7uYlrWiRc
	0jGgjt71vOeAS+gSmOSE03KEjHnTSF+8aeoijOIMD+3nuX8es2l11SA=
X-Gm-Gg: AZFdTZczl+jO/SNiynqAEIoN5Hn0CZe/9xHP/fewKDBCj3QFOyOareHjuDJnewFs9FK
	2l0rAyOXI3LJLiYTV2guao7bQEaopF86LQ/6XYrsIDrVpqyJcaE/4WJ+NgdMuopOxU/QE4dP/OY
	hCENZbbrnsgs9oyb2YfhgbMgxOnkYtPUYcH23vyaILogPEmsMAlHjyuXr/lrF1IxvMgpN9+NFdr
	jp7k9J+UsWSPmCWIg2xzI/SGntJniAd2S7jEt2YrApsLbW4oatq02+/V89Ag/FBJvZlmsH/sODK
	j+1QhvD3DETRdzjVysvqfSVbg4c7v+5/NgUZ6/ngLxKY5uBTD1B1oDwQv5BVRBAWBFc3tyZFVob
	G4qiO/yhmnV4UfYG1CVwO0xVWzedxGW64DxZOfuUKaXrbNg4laH2PghDTQ2t9NvI1IGqYJrmuna
	HlFnD1EXbE5ouRqGWcYY+IsC/tFNJMXy690YF+vvLn7nP6dXTP2i768uW8yH4/U5TeGjkQEN1SI
	+jcATJ8J+SDlnY023f7cF4XokoP4/45AYHmxyuGNqckbMwLTQVVZNao2KHuXiWtB7gZg6zQEn3f
	831g+M9usz7Zc5JERqYmP/47xleYeimw7eQ5MnFbBg==
X-Received: by 2002:a05:620a:4446:b0:949:70f1:de2f with SMTP id af79cd13be357-949ba8260f2mr5255703885a.8.1795950405517;
        Sun, 29 Nov 2026 03:06:45 -0800 (PST)
Received: from github.com ([4.227.170.117])
        by smtp.gmail.com with ESMTPSA id af79cd13be357-949bb3bec3dsm2276157985a.23.2026.11.29.03.06.44
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sun, 29 Nov 2026 03:06:45 -0800 (PST)
From: MPTCP CI <wpasupplicant.patchew@gmail.com>
To: Lin Lei <llleigoing@gmail.com>
Cc: mptcp@lists.linux.dev
Reply-To: mptcp@lists.linux.dev
In-Reply-To: <20261129085228.2007714-1-llleigoing@gmail.com>
References: <20261129085228.2007714-1-llleigoing@gmail.com>
Subject: Re: [PATCH mptcp-net] mptcp: avoid underflow when growing subflow
 rcvbuf
Message-ID: <81ef2fee-f124-f24b-7774-d9ff82ce7c00@gmail.com>
Content-Transfer-Encoding: quoted-printable
Date: Sun, 29 Nov 2026 11:06:44 +0000
X-Mailing-List: mptcp@lists.linux.dev
List-Id: <mptcp.lists.linux.dev>
List-Post: <mailto:mptcp@lists.linux.dev>
List-Help: <mailto:mptcp+help@lists.linux.dev>
List-Subscribe: <mailto:mptcp+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:mptcp+unsubscribe@lists.linux.dev>
List-Owner: <mailto:mptcp+owner@lists.linux.dev>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=utf-8

Hi Lin,

Thank you for your modifications, that's great!

Our CI did some validations and here is its report:

- KVM Validation: normal (except selftest_mptcp_join): Success! =E2=9C=85
- KVM Validation: normal (only selftest_mptcp_join): Critical: 85 Call =
Trace(s) - Critical: Global Timeout =E2=9D=8C
- KVM Validation: debug =
(except selftest_mptcp_join): Success! =E2=9C=85
- KVM Validation: debug =
(only selftest_mptcp_join): Success! =E2=9C=85
- KVM Validation: btf-normal=
 (only bpftest_all): Success! =E2=9C=85
- KVM Validation: btf-debug (only =
bpftest_all): Success! =E2=9C=85
- Perf: Unstable: 1 failed test(s): =
regression:sched-bbr(5) =E2=9A=A0=EF=B8=8F  (15 new outliers to review) | =
Unstable: 2 failed test(s): validation:sched-loss validation:sched-weak-sec=
ondary =E2=9A=A0=EF=B8=8F  (21 new outliers to review) | Unstable: 3 failed=
 test(s): regression:sched-clientlim(4) regression:sched-weak-secondary(3) =
validation:sched-mem-pressure =E2=9A=A0=EF=B8=8F  (10 new outliers to =
review) | Success! =E2=9C=85 (7 new outliers to review)
- Task: https://github.com/multipath-tcp/mptcp_net-next/actions/runs/462461=
36723

Initiator: Patchew Applier
Commits: https://github.=
com/multipath-tcp/mptcp_net-next/commits/59062350a34a
Patchwork: https://patchwork.kernel.org/project/mptcp/list/?=
series=3D1225603


If there are some issues, you can reproduce them using =
the same environment as
the one used by the CI thanks to a docker image, e.=
g.:

    $ cd [kernel source code]
    $ docker run -v "${PWD}:${PWD}:rw" =
-w "${PWD}" --privileged --rm -it \
        --pull always =
mptcp/mptcp-upstream-virtme-docker:latest \
        auto-normal

For more details:

    https://github.com/multipath-tcp/mptcp-upstream-virt=
me-docker


Please note that despite all the efforts that have been already=
 done to have a
stable tests suite when executed on a public CI like here, =
it is possible some
reported issues are not due to your modifications. =
Still, do not hesitate to
help us improve that ;-)

Cheers,
MPTCP GH Action bot
Bot operated by Matthieu Baerts (NGI0 =
Core)
